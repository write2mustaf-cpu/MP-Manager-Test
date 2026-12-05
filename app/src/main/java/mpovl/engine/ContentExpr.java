package mpovl.engine;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * Small, dependency-free expression evaluator for dialog content. It intentionally supports
 * only deterministic value expressions: no reflection, no code loading, no I/O.
 */
public final class ContentExpr {

    private ContentExpr() {
    }

    public static Object eval(String expression, Map<String, Object> vars) {
        if (expression == null || expression.trim().isEmpty()) return "";
        try {
            Parser parser = new Parser(expression, vars);
            Object value = parser.parseTernary();
            parser.skip();
            if (parser.pos != expression.length()) return "";
            return value == null ? "" : value;
        } catch (Throwable ignored) {
            return "";
        }
    }

    public static String text(Object value) {
        if (value == null) return "";
        if (value instanceof Double) {
            double d = (Double) value;
            if (d == Math.rint(d) && !Double.isInfinite(d)) return String.valueOf((long) d);
        }
        if (value instanceof Boolean) return ((Boolean) value) ? "true" : "false";
        return String.valueOf(value);
    }

    public static boolean truth(Object value) {
        if (value instanceof Boolean) return (Boolean) value;
        if (value instanceof Number) return ((Number) value).doubleValue() != 0;
        String s = text(value).trim();
        return s.length() > 0 && !"0".equals(s) && !"false".equalsIgnoreCase(s)
                && !"null".equalsIgnoreCase(s);
    }

    public static double number(Object value, double fallback) {
        if (value instanceof Number) return ((Number) value).doubleValue();
        try {
            return Double.parseDouble(text(value).trim());
        } catch (Exception ignored) {
            return fallback;
        }
    }

    private static final class Parser {
        private final String source;
        private final Map<String, Object> vars;
        private int pos;

        Parser(String source, Map<String, Object> vars) {
            this.source = source;
            this.vars = vars;
        }

        Object parseTernary() {
            Object condition = parseOr();
            skip();
            if (match('?')) {
                Object yes = parseTernary();
                skip();
                if (!match(':')) throw new IllegalArgumentException("expected :");
                Object no = parseTernary();
                return truth(condition) ? yes : no;
            }
            return condition;
        }

        Object parseOr() {
            Object left = parseAnd();
            while (true) {
                skip();
                if (!match("||")) break;
                Object right = parseAnd();
                left = truth(left) || truth(right);
            }
            return left;
        }

        Object parseAnd() {
            Object left = parseEquality();
            while (true) {
                skip();
                if (!match("&&")) break;
                Object right = parseEquality();
                left = truth(left) && truth(right);
            }
            return left;
        }

        Object parseEquality() {
            Object left = parseCompare();
            while (true) {
                skip();
                if (match("==") || match("=")) {
                    Object right = parseCompare();
                    left = equal(left, right);
                } else if (match("!=")) {
                    Object right = parseCompare();
                    left = !equal(left, right);
                } else {
                    break;
                }
            }
            return left;
        }

        Object parseCompare() {
            Object left = parseAdd();
            while (true) {
                skip();
                String op = null;
                if (match("<=")) op = "<=";
                else if (match(">=")) op = ">=";
                else if (match("<")) op = "<";
                else if (match(">")) op = ">";
                if (op == null) break;
                Object right = parseAdd();
                int cmp = compare(left, right);
                if ("<=".equals(op)) left = cmp <= 0;
                else if (">=".equals(op)) left = cmp >= 0;
                else if ("<".equals(op)) left = cmp < 0;
                else left = cmp > 0;
            }
            return left;
        }

        Object parseAdd() {
            Object left = parseMul();
            while (true) {
                skip();
                if (match('+')) {
                    Object right = parseMul();
                    Double a = numeric(left);
                    Double b = numeric(right);
                    if (a != null && b != null) {
                        left = a + b;
                    } else {
                        left = text(left) + text(right);
                    }
                } else if (match('-')) {
                    left = number(left, 0) - number(parseMul(), 0);
                } else {
                    break;
                }
            }
            return left;
        }

        Object parseMul() {
            Object left = parseUnary();
            while (true) {
                skip();
                if (match('*')) {
                    left = number(left, 0) * number(parseUnary(), 0);
                } else if (match('/')) {
                    double divisor = number(parseUnary(), 0);
                    left = divisor == 0 ? 0d : number(left, 0) / divisor;
                } else if (match('%')) {
                    double divisor = number(parseUnary(), 0);
                    left = divisor == 0 ? 0d : number(left, 0) % divisor;
                } else {
                    break;
                }
            }
            return left;
        }

        Object parseUnary() {
            skip();
            if (match('!')) return !truth(parseUnary());
            if (match('-')) return -number(parseUnary(), 0);
            if (match('+')) return number(parseUnary(), 0);
            return parsePrimary();
        }

        Object parsePrimary() {
            skip();
            if (pos >= source.length()) throw new IllegalArgumentException("expected value");
            char c = source.charAt(pos);
            if (c == '(') {
                pos++;
                Object value = parseTernary();
                skip();
                if (!match(')')) throw new IllegalArgumentException("expected )");
                return value;
            }
            if (c == '\'' || c == '"') return parseString(c);
            if (Character.isDigit(c) || (c == '.' && pos + 1 < source.length()
                    && Character.isDigit(source.charAt(pos + 1)))) {
                return parseNumber();
            }
            String name = parseName();
            if (name.isEmpty()) {
                pos++;
                return "";
            }
            if ("true".equals(name)) return Boolean.TRUE;
            if ("false".equals(name)) return Boolean.FALSE;
            if ("null".equals(name)) return "";
            skip();
            if (match('(')) {
                List<Object> args = new ArrayList<Object>();
                skip();
                if (!match(')')) {
                    do {
                        args.add(parseTernary());
                        skip();
                    } while (match(','));
                    if (!match(')')) throw new IllegalArgumentException("expected )");
                }
                return call(name, args);
            }
            return vars == null ? "" : vars.get(name);
        }

        String parseName() {
            int start = pos;
            while (pos < source.length()) {
                char c = source.charAt(pos);
                if (Character.isLetterOrDigit(c) || c == '_' || c == '$' || c == '.') pos++;
                else break;
            }
            return source.substring(start, pos);
        }

        String parseString(char quote) {
            pos++;
            StringBuilder out = new StringBuilder();
            while (pos < source.length()) {
                char c = source.charAt(pos++);
                if (c == quote) break;
                if (c == '\\' && pos < source.length()) {
                    char next = source.charAt(pos++);
                    if (next == 'n') out.append('\n');
                    else if (next == 't') out.append('\t');
                    else if (next == 'r') out.append('\r');
                    else out.append(next);
                } else {
                    out.append(c);
                }
            }
            return out.toString();
        }

        Double parseNumber() {
            int start = pos;
            while (pos < source.length() && Character.isDigit(source.charAt(pos))) pos++;
            if (pos < source.length() && source.charAt(pos) == '.') {
                pos++;
                while (pos < source.length() && Character.isDigit(source.charAt(pos))) pos++;
            }
            return Double.parseDouble(source.substring(start, pos));
        }

        void skip() {
            while (pos < source.length() && Character.isWhitespace(source.charAt(pos))) pos++;
        }

        boolean match(char c) {
            skip();
            if (pos < source.length() && source.charAt(pos) == c) {
                pos++;
                return true;
            }
            return false;
        }

        boolean match(String text) {
            skip();
            if (source.regionMatches(pos, text, 0, text.length())) {
                pos += text.length();
                return true;
            }
            return false;
        }
    }

    private static Object call(String name, List<Object> args) {
        if ("if".equals(name)) {
            return args.size() > 1 && truth(arg(0, args)) ? arg(1, args)
                    : args.size() > 2 ? arg(2, args) : "";
        }
        if ("coalesce".equals(name)) {
            for (Object value : args) {
                if (truth(value)) return value;
            }
            return "";
        }
        if ("len".equals(name)) return (double) text(arg(0, args)).length();
        if ("lower".equals(name)) return text(arg(0, args)).toLowerCase();
        if ("upper".equals(name)) return text(arg(0, args)).toUpperCase();
        if ("trim".equals(name)) return text(arg(0, args)).trim();
        if ("int".equals(name)) return (double) (long) number(arg(0, args), 0);
        if ("float".equals(name)) return number(arg(0, args), 0);
        if ("str".equals(name)) return text(arg(0, args));
        if ("bool".equals(name)) return truth(arg(0, args));
        if ("abs".equals(name)) return Math.abs(number(arg(0, args), 0));
        if ("min".equals(name)) {
            double value = Double.POSITIVE_INFINITY;
            for (Object item : args) value = Math.min(value, number(item, value));
            return value;
        }
        if ("max".equals(name)) {
            double value = Double.NEGATIVE_INFINITY;
            for (Object item : args) value = Math.max(value, number(item, value));
            return value;
        }
        if ("round".equals(name)) return (double) Math.round(number(arg(0, args), 0));
        if ("floor".equals(name)) return Math.floor(number(arg(0, args), 0));
        if ("ceil".equals(name)) return Math.ceil(number(arg(0, args), 0));
        if ("contains".equals(name)) return text(arg(0, args)).contains(text(arg(1, args)));
        if ("startsWith".equals(name)) return text(arg(0, args)).startsWith(text(arg(1, args)));
        if ("endsWith".equals(name)) return text(arg(0, args)).endsWith(text(arg(1, args)));
        if ("replace".equals(name)) {
            return text(arg(0, args)).replace(text(arg(1, args)), text(arg(2, args)));
        }
        if ("substr".equals(name)) {
            String value = text(arg(0, args));
            int start = (int) number(arg(1, args), 0);
            int length = args.size() > 2 ? (int) number(arg(2, args), 0) : value.length() - start;
            start = Math.max(0, Math.min(start, value.length()));
            int end = Math.max(start, Math.min(value.length(), start + length));
            return value.substring(start, end);
        }
        if ("matches".equals(name)) {
            try {
                return text(arg(0, args)).matches(text(arg(1, args)));
            } catch (Exception ignored) {
                return false;
            }
        }
        if ("concat".equals(name)) {
            StringBuilder out = new StringBuilder();
            for (Object item : args) out.append(text(item));
            return out.toString();
        }
        return "";
    }

    private static Object arg(int index, List<Object> args) {
        return index < args.size() ? args.get(index) : "";
    }

    private static boolean equal(Object a, Object b) {
        Double na = numeric(a);
        Double nb = numeric(b);
        if (na != null && nb != null) return na.doubleValue() == nb.doubleValue();
        if (a instanceof Boolean || b instanceof Boolean) {
            return truth(a) == truth(b);
        }
        return text(a).equals(text(b));
    }

    private static int compare(Object a, Object b) {
        Double na = numeric(a);
        Double nb = numeric(b);
        if (na != null && nb != null) {
            return Double.compare(na.doubleValue(), nb.doubleValue());
        }
        return text(a).compareTo(text(b));
    }

    private static Double numeric(Object value) {
        if (value instanceof Number) return ((Number) value).doubleValue();
        String s = text(value).trim();
        if (s.isEmpty()) return null;
        try {
            return Double.valueOf(s);
        } catch (Exception ignored) {
            return null;
        }
    }
}
