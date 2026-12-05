package mpovl.engine;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Minimal JSON reader/writer used by the injected workflow engine.
 * Kept dependency-free so the same code runs inside host APKs and in JVM tests.
 */
public final class MpJson {

    private MpJson() {
    }

    public static Object parse(String text) {
        if (text == null) return null;
        Parser parser = new Parser(text);
        Object value = parser.value();
        parser.ws();
        if (parser.i != text.length()) {
            throw new IllegalArgumentException("Trailing JSON at " + parser.i);
        }
        return value;
    }

    public static String stringify(Object value) {
        StringBuilder sb = new StringBuilder();
        write(sb, value);
        return sb.toString();
    }

    @SuppressWarnings("unchecked")
    public static Map<String, Object> obj(Object value) {
        return value instanceof Map ? (Map<String, Object>) value : null;
    }

    @SuppressWarnings("unchecked")
    public static List<Object> arr(Object value) {
        return value instanceof List ? (List<Object>) value : null;
    }

    public static String str(Map<String, Object> map, String key, String def) {
        if (map == null) return def;
        Object value = map.get(key);
        return value == null ? def : String.valueOf(value);
    }

    public static double dbl(Map<String, Object> map, String key, double def) {
        if (map == null) return def;
        Object value = map.get(key);
        if (value instanceof Number) return ((Number) value).doubleValue();
        if (value instanceof String) {
            try {
                return Double.parseDouble(((String) value).trim());
            } catch (NumberFormatException ignored) {
            }
        }
        return def;
    }

    public static long num(Map<String, Object> map, String key, long def) {
        if (map == null) return def;
        Object value = map.get(key);
        if (value instanceof Number) return ((Number) value).longValue();
        if (value != null) {
            try {
                return (long) Double.parseDouble(String.valueOf(value).trim());
            } catch (Exception ignored) {
            }
        }
        return def;
    }

    public static boolean bool(Map<String, Object> map, String key, boolean def) {
        if (map == null) return def;
        Object value = map.get(key);
        if (value instanceof Boolean) return (Boolean) value;
        if (value != null) {
            String s = String.valueOf(value).trim();
            return "true".equalsIgnoreCase(s) || "1".equals(s) || "yes".equalsIgnoreCase(s);
        }
        return def;
    }

    private static void write(StringBuilder sb, Object value) {
        if (value == null) {
            sb.append("null");
        } else if (value instanceof String) {
            writeString(sb, (String) value);
        } else if (value instanceof Boolean || value instanceof Number) {
            sb.append(String.valueOf(value));
        } else if (value instanceof Map) {
            sb.append('{');
            boolean first = true;
            for (Object entryObj : ((Map<?, ?>) value).entrySet()) {
                Map.Entry<?, ?> entry = (Map.Entry<?, ?>) entryObj;
                if (!first) sb.append(',');
                first = false;
                writeString(sb, String.valueOf(entry.getKey()));
                sb.append(':');
                write(sb, entry.getValue());
            }
            sb.append('}');
        } else if (value instanceof List) {
            sb.append('[');
            List<?> list = (List<?>) value;
            for (int i = 0; i < list.size(); i++) {
                if (i > 0) sb.append(',');
                write(sb, list.get(i));
            }
            sb.append(']');
        } else {
            writeString(sb, String.valueOf(value));
        }
    }

    private static void writeString(StringBuilder sb, String s) {
        sb.append('"');
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '"':
                    sb.append("\\\"");
                    break;
                case '\\':
                    sb.append("\\\\");
                    break;
                case '\n':
                    sb.append("\\n");
                    break;
                case '\r':
                    sb.append("\\r");
                    break;
                case '\t':
                    sb.append("\\t");
                    break;
                case '\b':
                    sb.append("\\b");
                    break;
                case '\f':
                    sb.append("\\f");
                    break;
                default:
                    if (c < 0x20) {
                        sb.append("\\u");
                        String hex = Integer.toHexString(c);
                        for (int p = hex.length(); p < 4; p++) sb.append('0');
                        sb.append(hex);
                    } else {
                        sb.append(c);
                    }
            }
        }
        sb.append('"');
    }

    private static final class Parser {
        private final String s;
        private int i;

        Parser(String s) {
            this.s = s;
        }

        void ws() {
            while (i < s.length() && Character.isWhitespace(s.charAt(i))) i++;
        }

        Object value() {
            ws();
            if (i >= s.length()) throw err("Unexpected end");
            char c = s.charAt(i);
            if (c == '{') return object();
            if (c == '[') return array();
            if (c == '"') return string();
            if (c == 't') return literal("true", Boolean.TRUE);
            if (c == 'f') return literal("false", Boolean.FALSE);
            if (c == 'n') return literal("null", null);
            return number();
        }

        private Map<String, Object> object() {
            Map<String, Object> map = new LinkedHashMap<String, Object>();
            i++;
            ws();
            if (peek('}')) {
                i++;
                return map;
            }
            while (true) {
                ws();
                if (!peek('"')) throw err("Expected key");
                String key = string();
                ws();
                if (!peek(':')) throw err("Expected ':'");
                i++;
                map.put(key, value());
                ws();
                if (peek(',')) {
                    i++;
                    continue;
                }
                if (peek('}')) {
                    i++;
                    return map;
                }
                throw err("Expected ',' or '}'");
            }
        }

        private List<Object> array() {
            List<Object> list = new ArrayList<Object>();
            i++;
            ws();
            if (peek(']')) {
                i++;
                return list;
            }
            while (true) {
                list.add(value());
                ws();
                if (peek(',')) {
                    i++;
                    continue;
                }
                if (peek(']')) {
                    i++;
                    return list;
                }
                throw err("Expected ',' or ']'");
            }
        }

        private String string() {
            i++;
            StringBuilder sb = new StringBuilder();
            while (i < s.length()) {
                char c = s.charAt(i++);
                if (c == '"') return sb.toString();
                if (c != '\\') {
                    sb.append(c);
                    continue;
                }
                if (i >= s.length()) throw err("Bad escape");
                char e = s.charAt(i++);
                switch (e) {
                    case '"':
                        sb.append('"');
                        break;
                    case '\\':
                        sb.append('\\');
                        break;
                    case '/':
                        sb.append('/');
                        break;
                    case 'b':
                        sb.append('\b');
                        break;
                    case 'f':
                        sb.append('\f');
                        break;
                    case 'n':
                        sb.append('\n');
                        break;
                    case 'r':
                        sb.append('\r');
                        break;
                    case 't':
                        sb.append('\t');
                        break;
                    case 'u':
                        if (i + 4 > s.length()) throw err("Bad unicode escape");
                        sb.append((char) Integer.parseInt(s.substring(i, i + 4), 16));
                        i += 4;
                        break;
                    default:
                        throw err("Bad escape");
                }
            }
            throw err("Unterminated string");
        }

        private Object number() {
            int start = i;
            if (peek('-')) i++;
            while (i < s.length() && Character.isDigit(s.charAt(i))) i++;
            boolean decimal = false;
            if (peek('.')) {
                decimal = true;
                i++;
                while (i < s.length() && Character.isDigit(s.charAt(i))) i++;
            }
            if (peek('e') || peek('E')) {
                decimal = true;
                i++;
                if (peek('+') || peek('-')) i++;
                while (i < s.length() && Character.isDigit(s.charAt(i))) i++;
            }
            if (start == i) throw err("Expected value");
            String raw = s.substring(start, i);
            try {
                if (decimal) return Double.valueOf(raw);
                return Long.valueOf(raw);
            } catch (NumberFormatException e) {
                throw err("Bad number");
            }
        }

        private Object literal(String word, Object value) {
            if (!s.startsWith(word, i)) throw err("Expected " + word);
            i += word.length();
            return value;
        }

        private boolean peek(char c) {
            return i < s.length() && s.charAt(i) == c;
        }

        private IllegalArgumentException err(String message) {
            return new IllegalArgumentException(message + " at " + i);
        }
    }
}
