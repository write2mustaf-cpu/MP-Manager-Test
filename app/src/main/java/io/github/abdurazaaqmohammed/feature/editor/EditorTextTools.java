package io.github.abdurazaaqmohammed.feature.editor;

import java.util.ArrayList;
import java.util.List;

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
