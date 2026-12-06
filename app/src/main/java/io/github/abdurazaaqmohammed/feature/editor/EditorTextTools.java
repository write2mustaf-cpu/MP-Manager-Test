package io.github.abdurazaaqmohammed.feature.editor;

import java.io.ByteArrayOutputStream;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Pure text transformations shared by the code editor and unit tests. */
public final class EditorTextTools {

    public enum CaseStyle { PASCAL, CAMEL, SNAKE, KEBAB, CONSTANT, DOT }

    private EditorTextTools() {}

    public static String convertCase(String text, CaseStyle style) {
        List<String> words = words(text);
        if (words.isEmpty()) return text;
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < words.size(); i++) {
            String word = words.get(i).toLowerCase(java.util.Locale.ROOT);
            switch (style) {
                case PASCAL:
                    out.append(capitalize(word));
                    break;
                case CAMEL:
                    out.append(i == 0 ? word : capitalize(word));
                    break;
                case SNAKE:
                    if (i > 0) out.append('_');
                    out.append(word);
                    break;
                case KEBAB:
                    if (i > 0) out.append('-');
                    out.append(word);
                    break;
                case CONSTANT:
                    if (i > 0) out.append('_');
                    out.append(word.toUpperCase(java.util.Locale.ROOT));
                    break;
                case DOT:
                    if (i > 0) out.append('.');
                    out.append(word);
                    break;
            }
        }
        return out.toString();
    }

    public static String reverseLines(String text) {
        String[] lines = text.split("\n", -1);
        StringBuilder out = new StringBuilder(text.length());
        for (int i = lines.length - 1; i >= 0; i--) {
            out.append(lines[i]);
            if (i > 0) out.append('\n');
        }
        return out.toString();
    }

    public static String sortLinesByLength(String text) {
        String[] lines = text.split("\n", -1);
        java.util.Arrays.sort(lines, (a, b) -> Integer.compare(a.length(), b.length()));
        return join(lines);
    }

    public static String htmlToPlainText(String text) {
        String out = text.replaceAll("(?is)<(script|style)[^>]*>.*?</\\1>", "");
        out = out.replaceAll("(?i)<br\\s*/?>", "\n");
        out = out.replaceAll("(?i)</(p|div|li|tr|h[1-6])>", "\n");
        out = out.replaceAll("(?s)<[^>]+>", "");
        out = decodeHtmlEntities(out);
        out = out.replaceAll("[ \\t]+\n", "\n");
        out = out.replaceAll("\n{3,}", "\n\n");
        return out.trim();
    }

    public static String decodeHtmlEntities(String text) {
        String out = text.replace("&nbsp;", " ")
                .replace("&amp;", "&")
                .replace("&lt;", "<")
                .replace("&gt;", ">")
                .replace("&quot;", "\"")
                .replace("&apos;", "'")
                .replace("&#39;", "'");
        Matcher matcher = Pattern.compile("&#(x?)([0-9a-fA-F]+);").matcher(out);
        StringBuffer sb = new StringBuffer();
        while (matcher.find()) {
            try {
                int codePoint = Integer.parseInt(matcher.group(2), matcher.group(1).isEmpty() ? 10 : 16);
                matcher.appendReplacement(sb,
                        Matcher.quoteReplacement(new String(Character.toChars(codePoint))));
            } catch (RuntimeException e) {
                matcher.appendReplacement(sb, Matcher.quoteReplacement(matcher.group()));
            }
        }
        matcher.appendTail(sb);
        return sb.toString();
    }

    public static String sortLinesNatural(String text, boolean ascending) {
        String[] lines = text.split("\n", -1);
        java.util.Arrays.sort(lines, (a, b) -> (ascending ? 1 : -1) * naturalCompare(a.trim(), b.trim()));
        return join(lines);
    }

    private static int naturalCompare(String a, String b) {
        int i = 0, j = 0;
        while (i < a.length() && j < b.length()) {
            char ca = a.charAt(i), cb = b.charAt(j);
            if (Character.isDigit(ca) && Character.isDigit(cb)) {
                int startA = i, startB = j;
                while (i < a.length() && Character.isDigit(a.charAt(i))) i++;
                while (j < b.length() && Character.isDigit(b.charAt(j))) j++;
                String na = a.substring(startA, i).replaceFirst("^0+(?!$)", "");
                String nb = b.substring(startB, j).replaceFirst("^0+(?!$)", "");
                int cmp = na.length() != nb.length()
                        ? Integer.compare(na.length(), nb.length())
                        : na.compareTo(nb);
                if (cmp != 0) return cmp;
            } else {
                int cmp = Character.compare(Character.toLowerCase(ca), Character.toLowerCase(cb));
                if (cmp != 0) return cmp;
                i++;
                j++;
            }
        }
        return Integer.compare(a.length() - i, b.length() - j);
    }

    public static String quoteLines(String text) {
        StringBuilder out = new StringBuilder();
        boolean first = true;
        for (String line : text.split("\n", -1)) {
            String trimmed = line.trim();
            if (trimmed.isEmpty()) continue;
            if (!first) out.append(",\n");
            out.append('"')
                    .append(trimmed.replace("\\", "\\\\").replace("\"", "\\\""))
                    .append('"');
            first = false;
        }
        return out.toString();
    }

    public static String unquoteLines(String text) {
        StringBuilder out = new StringBuilder();
        boolean first = true;
        for (String line : text.split("\n", -1)) {
            String trimmed = line.trim();
            if (trimmed.endsWith(",")) trimmed = trimmed.substring(0, trimmed.length() - 1).trim();
            if (trimmed.length() >= 2 && trimmed.startsWith("\"") && trimmed.endsWith("\"")) {
                trimmed = trimmed.substring(1, trimmed.length() - 1)
                        .replace("\\\"", "\"")
                        .replace("\\\\", "\\");
            }
            if (trimmed.isEmpty()) continue;
            if (!first) out.append('\n');
            out.append(trimmed);
            first = false;
        }
        return out.toString();
    }

    public static String removeDuplicateLines(String text, boolean ignoreCase) {
        java.util.Set<String> seen = new java.util.HashSet<>();
        StringBuilder out = new StringBuilder();
        boolean first = true;
        for (String line : text.split("\n", -1)) {
            String key = ignoreCase ? line.toLowerCase(java.util.Locale.ROOT) : line;
            if (!seen.add(key)) continue;
            if (!first) out.append('\n');
            out.append(line);
            first = false;
        }
        return out.toString();
    }

    public static String removeBlankLines(String text) {
        StringBuilder out = new StringBuilder();
        boolean first = true;
        for (String line : text.split("\n", -1)) {
            if (line.trim().isEmpty()) continue;
            if (!first) out.append('\n');
            out.append(line);
            first = false;
        }
        return out.toString();
    }

    public static String joinLinesWithDelimiter(String text, String delimiter) {
        String[] lines = text.split("\n", -1);
        StringBuilder out = new StringBuilder();
        boolean first = true;
        for (String line : lines) {
            String trimmed = line.trim();
            if (trimmed.isEmpty()) continue;
            if (!first) out.append(delimiter);
            out.append(trimmed);
            first = false;
        }
        return out.toString();
    }

    public static String splitByDelimiter(String text, String delimiter) {
        if (delimiter.isEmpty()) return text;
        String[] parts = text.split(Pattern.quote(delimiter), -1);
        StringBuilder out = new StringBuilder();
        boolean first = true;
        for (String part : parts) {
            String trimmed = part.trim();
            if (trimmed.isEmpty()) continue;
            if (!first) out.append('\n');
            out.append(trimmed);
            first = false;
        }
        return out.toString();
    }

    public static String numberLines(String text) {
        String[] lines = text.split("\n", -1);
        StringBuilder out = new StringBuilder(text.length() + lines.length * 4);
        for (int i = 0; i < lines.length; i++) {
            if (i > 0) out.append('\n');
            String line = lines[i];
            int indent = leadingWhitespace(line);
            out.append(line, 0, indent).append(i + 1).append(". ").append(line.substring(indent));
        }
        return out.toString();
    }

    public static String joinLines(String text) {
        String[] lines = text.split("\n", -1);
        int indent = lines.length == 0 ? 0 : leadingWhitespace(lines[0]);
        StringBuilder out = new StringBuilder(text.length());
        if (lines.length > 0) out.append(lines[0], 0, indent);
        boolean first = true;
        for (String line : lines) {
            String trimmed = line.trim();
            if (trimmed.isEmpty()) continue;
            if (!first) out.append(' ');
            out.append(trimmed);
            first = false;
        }
        return out.toString();
    }

    public static String surround(String text, String left, String right) {
        int indent = leadingWhitespace(text);
        return text.substring(0, indent) + left + text.substring(indent) + right;
    }

    public static String stripSurround(String text) {
        int indent = leadingWhitespace(text);
        String core = text.substring(indent);
        if (core.length() < 2) return text;
        char first = core.charAt(0);
        char last = core.charAt(core.length() - 1);
        boolean pair = (first == '"' && last == '"')
                || (first == '\'' && last == '\'')
                || (first == '(' && last == ')')
                || (first == '[' && last == ']')
                || (first == '{' && last == '}')
                || (first == '<' && last == '>');
        return pair ? text.substring(0, indent) + core.substring(1, core.length() - 1) : text;
    }

    public static String indentLines(String text, String indent) {
        if (indent.isEmpty()) return text;
        String[] lines = text.split("\n", -1);
        for (int i = 0; i < lines.length; i++) {
            if (!lines[i].isEmpty()) lines[i] = indent + lines[i];
        }
        return join(lines);
    }

    public static String unindentLines(String text, int width) {
        String[] lines = text.split("\n", -1);
        for (int i = 0; i < lines.length; i++) {
            if (lines[i].startsWith("\t")) {
                lines[i] = lines[i].substring(1);
                continue;
            }
            int removed = 0;
            while (removed < width && removed < lines[i].length() && lines[i].charAt(removed) == ' ') {
                removed++;
            }
            if (removed > 0) lines[i] = lines[i].substring(removed);
        }
        return join(lines);
    }

    public static String addPrefix(String text, String prefix) {
        if (prefix.isEmpty()) return text;
        String[] lines = text.split("\n", -1);
        for (int i = 0; i < lines.length; i++) {
            if (!lines[i].isEmpty()) lines[i] = prefix + lines[i];
        }
        return String.join("\n", lines);
    }

    public static String addSuffix(String text, String suffix) {
        if (suffix.isEmpty()) return text;
        String[] lines = text.split("\n", -1);
        for (int i = 0; i < lines.length; i++) {
            if (!lines[i].isEmpty()) lines[i] = lines[i] + suffix;
        }
        return String.join("\n", lines);
    }

    public static String removePrefix(String text, String prefix) {
        if (prefix.isEmpty()) return text;
        String[] lines = text.split("\n", -1);
        for (int i = 0; i < lines.length; i++) {
            if (lines[i].startsWith(prefix)) lines[i] = lines[i].substring(prefix.length());
        }
        return String.join("\n", lines);
    }

    public static String removeSuffix(String text, String suffix) {
        if (suffix.isEmpty()) return text;
        String[] lines = text.split("\n", -1);
        for (int i = 0; i < lines.length; i++) {
            if (lines[i].endsWith(suffix)) lines[i] = lines[i].substring(0, lines[i].length() - suffix.length());
        }
        return String.join("\n", lines);
    }

    public static String stripArabicDiacritics(String text) {
        return text.replaceAll("[\\u0610-\\u061A\\u064B-\\u065F\\u0670\\u06D6-\\u06ED]", "");
    }

    public static String removeTatweel(String text) {
        return text.replace("\u0640", "");
    }

    public static String normalizeArabic(String text) {
        return text.replace('\u0623', '\u0627')
                .replace('\u0625', '\u0627')
                .replace('\u0622', '\u0627')
                .replace('\u0671', '\u0627')
                .replace('\u0649', '\u064A')
                .replace('\u0629', '\u0647')
                .replace('\u0624', '\u0648')
                .replace('\u0626', '\u064A')
                .replace('\u06A9', '\u0643')
                .replace('\u06CC', '\u064A');
    }

    public static String arabicDigitsToWestern(String text) {
        StringBuilder out = new StringBuilder(text.length());
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            out.append(c >= '\u0660' && c <= '\u0669' ? (char) ('0' + c - '\u0660') : c);
        }
        return out.toString();
    }

    public static String westernDigitsToArabic(String text) {
        StringBuilder out = new StringBuilder(text.length());
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            out.append(c >= '0' && c <= '9' ? (char) ('\u0660' + c - '0') : c);
        }
        return out.toString();
    }

    public static String urlEncode(String text) {
        try {
            return URLEncoder.encode(text, StandardCharsets.UTF_8.name());
        } catch (Exception e) {
            return text;
        }
    }

    public static String urlDecode(String text) {
        try {
            return URLDecoder.decode(text, StandardCharsets.UTF_8.name());
        } catch (Exception e) {
            return text;
        }
    }

    public static String hexEncode(String text) {
        StringBuilder out = new StringBuilder(text.length() * 2);
        for (byte b : text.getBytes(StandardCharsets.UTF_8)) {
            out.append(String.format(java.util.Locale.ROOT, "%02x", b & 0xff));
        }
        return out.toString();
    }

    public static String hexDecode(String text) {
        String clean = text.replaceAll("\\s+", "");
        if ((clean.length() & 1) != 0) return null;
        ByteArrayOutputStream out = new ByteArrayOutputStream(clean.length() / 2);
        try {
            for (int i = 0; i < clean.length(); i += 2) {
                out.write(Integer.parseInt(clean.substring(i, i + 2), 16));
            }
        } catch (NumberFormatException e) {
            return null;
        }
        return new String(out.toByteArray(), StandardCharsets.UTF_8);
    }

    public static String unicodeEscape(String text) {
        StringBuilder out = new StringBuilder(text.length() * 6);
        for (int i = 0; i < text.length(); i++) {
            out.append(String.format(java.util.Locale.ROOT, "\\u%04x", (int) text.charAt(i)));
        }
        return out.toString();
    }

    public static String unicodeUnescape(String text) {
        StringBuilder out = new StringBuilder(text.length());
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (c == '\\' && i + 5 < text.length() && text.charAt(i + 1) == 'u') {
                try {
                    out.append((char) Integer.parseInt(text.substring(i + 2, i + 6), 16));
                    i += 5;
                    continue;
                } catch (NumberFormatException ignored) {
                }
            }
            out.append(c);
        }
        return out.toString();
    }

    public static String toggleLineComments(String text, String prefix, String suffix) {
        if (prefix == null || prefix.isEmpty()) return text;
        String[] lines = text.split("\n", -1);
        boolean any = false;
        boolean all = true;
        for (String line : lines) {
            if (line.trim().isEmpty()) continue;
            any = true;
            if (!isCommented(line, prefix, suffix)) {
                all = false;
                break;
            }
        }
        if (!any) return text;
        StringBuilder out = new StringBuilder(text.length() + lines.length * (prefix.length() + 2));
        for (int i = 0; i < lines.length; i++) {
            if (i > 0) out.append('\n');
            String line = lines[i];
            if (line.trim().isEmpty()) {
                out.append(line);
            } else if (all) {
                out.append(removeComment(line, prefix, suffix));
            } else {
                out.append(isCommented(line, prefix, suffix) ? line : addComment(line, prefix, suffix));
            }
        }
        return out.toString();
    }

    public static String xmlEscape(String text) {
        return text.replace("&", "&amp;")
                .replace("<", "&lt;")
                .replace(">", "&gt;")
                .replace("\"", "&quot;")
                .replace("'", "&apos;");
    }

    public static String xmlUnescape(String text) {
        return text.replace("&lt;", "<")
                .replace("&gt;", ">")
                .replace("&quot;", "\"")
                .replace("&apos;", "'")
                .replace("&amp;", "&");
    }

    public static String jsonEscape(String text) {
        StringBuilder out = new StringBuilder(text.length() + 16);
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            switch (c) {
                case '\\': out.append("\\\\"); break;
                case '"': out.append("\\\""); break;
                case '\b': out.append("\\b"); break;
                case '\f': out.append("\\f"); break;
                case '\n': out.append("\\n"); break;
                case '\r': out.append("\\r"); break;
                case '\t': out.append("\\t"); break;
                default:
                    if (c < 0x20) out.append(String.format(java.util.Locale.ROOT, "\\u%04x", (int) c));
                    else out.append(c);
            }
        }
        return out.toString();
    }

    public static String jsonUnescape(String text) {
        StringBuilder out = new StringBuilder(text.length());
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (c != '\\' || i + 1 >= text.length()) {
                out.append(c);
                continue;
            }
            char next = text.charAt(++i);
            switch (next) {
                case '"': out.append('"'); break;
                case '\\': out.append('\\'); break;
                case '/': out.append('/'); break;
                case 'b': out.append('\b'); break;
                case 'f': out.append('\f'); break;
                case 'n': out.append('\n'); break;
                case 'r': out.append('\r'); break;
                case 't': out.append('\t'); break;
                case 'u':
                    if (i + 4 < text.length()) {
                        try {
                            out.append((char) Integer.parseInt(text.substring(i + 1, i + 5), 16));
                            i += 4;
                        } catch (NumberFormatException e) {
                            out.append("\\u");
                        }
                    } else {
                        out.append("\\u");
                    }
                    break;
                default: out.append(next);
            }
        }
        return out.toString();
    }

    private static List<String> words(String text) {
        String normalized = text
                .replaceAll("([a-z0-9])([A-Z])", "$1 $2")
                .replaceAll("([A-Z]+)([A-Z][a-z])", "$1 $2")
                .replaceAll("[^A-Za-z0-9]+", " ")
                .trim();
        List<String> result = new ArrayList<>();
        if (normalized.isEmpty()) return result;
        for (String word : normalized.split("\\s+")) {
            if (!word.isEmpty()) result.add(word);
        }
        return result;
    }

    private static boolean isCommented(String line, String prefix, String suffix) {
        String trimmed = line.trim();
        return trimmed.startsWith(prefix) && (suffix.isEmpty() || trimmed.endsWith(suffix));
    }

    private static String addComment(String line, String prefix, String suffix) {
        int indent = leadingWhitespace(line);
        String body = line.substring(indent);
        int end = body.length();
        while (end > 0 && (body.charAt(end - 1) == ' ' || body.charAt(end - 1) == '\t')) end--;
        String trailing = body.substring(end);
        body = body.substring(0, end);
        String marked = prefix + " " + body + (suffix.isEmpty() ? "" : " " + suffix);
        return line.substring(0, indent) + marked + trailing;
    }

    private static String removeComment(String line, String prefix, String suffix) {
        int indent = leadingWhitespace(line);
        String body = line.substring(indent);
        int end = body.length();
        while (end > 0 && (body.charAt(end - 1) == ' ' || body.charAt(end - 1) == '\t')) end--;
        String trailing = body.substring(end);
        body = body.substring(0, end);
        if (body.startsWith(prefix)) body = body.substring(prefix.length());
        if (body.startsWith(" ")) body = body.substring(1);
        if (!suffix.isEmpty() && body.endsWith(suffix)) {
            body = body.substring(0, body.length() - suffix.length());
            if (body.endsWith(" ")) body = body.substring(0, body.length() - 1);
        }
        return line.substring(0, indent) + body + trailing;
    }

    private static String join(String[] lines) {
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < lines.length; i++) {
            if (i > 0) out.append('\n');
            out.append(lines[i]);
        }
        return out.toString();
    }

    private static int leadingWhitespace(String line) {
        int indent = 0;
        while (indent < line.length()
                && (line.charAt(indent) == ' ' || line.charAt(indent) == '\t')) {
            indent++;
        }
        return indent;
    }

    private static String capitalize(String word) {
        if (word.isEmpty()) return word;
        return Character.toUpperCase(word.charAt(0)) + word.substring(1);
    }
}
