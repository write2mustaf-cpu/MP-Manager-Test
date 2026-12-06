package io.github.abdurazaaqmohammed.feature.editor;

import static org.junit.Assert.assertEquals;

import org.junit.Test;

public class EditorTextToolsTest {

    @Test
    public void convertsIdentifiersToEveryCaseStyle() {
        String input = "fooBar baz-qux XMLParser";
        assertEquals("FooBarBazQuxXmlParser", EditorTextTools.convertCase(input, EditorTextTools.CaseStyle.PASCAL));
        assertEquals("fooBarBazQuxXmlParser", EditorTextTools.convertCase(input, EditorTextTools.CaseStyle.CAMEL));
        assertEquals("foo_bar_baz_qux_xml_parser", EditorTextTools.convertCase(input, EditorTextTools.CaseStyle.SNAKE));
        assertEquals("foo-bar-baz-qux-xml-parser", EditorTextTools.convertCase(input, EditorTextTools.CaseStyle.KEBAB));
        assertEquals("FOO_BAR_BAZ_QUX_XML_PARSER", EditorTextTools.convertCase(input, EditorTextTools.CaseStyle.CONSTANT));
        assertEquals("foo.bar.baz.qux.xml.parser", EditorTextTools.convertCase(input, EditorTextTools.CaseStyle.DOT));
    }

    @Test
    public void reversesSortsNumbersAndJoinsLines() {
        assertEquals("c\nb\na", EditorTextTools.reverseLines("a\nb\nc"));
        assertEquals("a\ncc\nbbb", EditorTextTools.sortLinesByLength("bbb\na\ncc"));
        assertEquals("  1. a\n2. b", EditorTextTools.numberLines("  a\nb"));
        assertEquals("  a b c", EditorTextTools.joinLines("  a\n  b\n\n c"));
    }

    @Test
    public void surroundsAndStripsSelection() {
        assertEquals("    \"value\"", EditorTextTools.surround("    value", "\"", "\""));
        assertEquals("    value", EditorTextTools.stripSurround("    \"value\""));
        assertEquals("    (value)", EditorTextTools.surround("    value", "(", ")"));
        assertEquals("    value", EditorTextTools.stripSurround("    (value)"));
        assertEquals("    value", EditorTextTools.stripSurround("    value"));
    }

    @Test
    public void quotesAndUnquotesLines() {
        assertEquals("\"a\",\n\"say \\\"hi\\\"\"",
                EditorTextTools.quoteLines(" a \nsay \"hi\"\n"));
        assertEquals("a\nsay \"hi\"",
                EditorTextTools.unquoteLines("\"a\",\n\"say \\\"hi\\\"\""));
        assertEquals("back\\slash", EditorTextTools.unquoteLines("\"back\\\\slash\""));
    }

    @Test
    public void removesDuplicateAndBlankLines() {
        assertEquals("a\nb\nc", EditorTextTools.removeDuplicateLines("a\nb\na\nc\nb", false));
        assertEquals("A\nb", EditorTextTools.removeDuplicateLines("A\na\nb\nA", true));
        assertEquals("a\n b ", EditorTextTools.removeBlankLines("a\n\n   \n b \n"));
    }

    @Test
    public void joinsAndSplitsOnDelimiter() {
        assertEquals("a, b, c", EditorTextTools.joinLinesWithDelimiter(" a \n\nb\nc ", ", "));
        assertEquals("a\nb\nc", EditorTextTools.splitByDelimiter(" a , b ,, c ", ","));
        assertEquals("a|b", EditorTextTools.joinLinesWithDelimiter("a\nb", "|"));
    }

    @Test
    public void indentsAndUnindentsLines() {
        assertEquals("  a\n\n  b", EditorTextTools.indentLines("a\n\nb", "  "));
        assertEquals("a\nb\nc", EditorTextTools.unindentLines("    a\n\tb\n c", 4));
    }

    @Test
    public void convertsHtmlToPlainText() {
        assertEquals("Hello & world",
                EditorTextTools.htmlToPlainText("<p>Hello &amp; <b>world</b></p>"));
        assertEquals("a\nb",
                EditorTextTools.htmlToPlainText("<div>a</div><div>b</div>"));
        assertEquals("line\nnext",
                EditorTextTools.htmlToPlainText("line<br/>next"));
        assertEquals("A \u00e9\u20ac",
                EditorTextTools.htmlToPlainText("A&nbsp;&#233;&#x20AC;"));
        assertEquals("visible",
                EditorTextTools.htmlToPlainText("<style>x{}</style><script>y()</script>visible"));
    }

    @Test
    public void sortsLinesNaturally() {
        assertEquals("item1\nitem2\nitem10", EditorTextTools.sortLinesNatural("item10\nitem2\nitem1", true));
        assertEquals("item10\nitem2\nitem1", EditorTextTools.sortLinesNatural("item2\nitem10\nitem1", false));
    }

    @Test
    public void addsAndRemovesLineAffixes() {
        assertEquals("> a\n> b", EditorTextTools.addPrefix("a\nb", "> "));
        assertEquals("a;\nb;", EditorTextTools.addSuffix("a\nb", ";"));
        assertEquals("> a\n\n> b", EditorTextTools.addPrefix("a\n\nb", "> "));
        assertEquals("a\nb", EditorTextTools.removePrefix("> a\n> b", "> "));
        assertEquals("a\nb", EditorTextTools.removeSuffix("a;\nb;", ";"));
    }

    @Test
    public void cleansAndNormalizesArabicText() {
        assertEquals("محمد", EditorTextTools.stripArabicDiacritics("مُحَمَّد"));
        assertEquals("محمد", EditorTextTools.removeTatweel("مـحـمـد"));
        assertEquals("احمد مصطفي مدرسه", EditorTextTools.normalizeArabic("أحمد مصطفى مدرسة"));
    }

    @Test
    public void convertsArabicAndWesternDigits() {
        assertEquals("123", EditorTextTools.arabicDigitsToWestern("١٢٣"));
        assertEquals("١٢٣", EditorTextTools.westernDigitsToArabic("123"));
    }

    @Test
    public void encodesUrlsHexAndUnicode() {
        assertEquals("a+b%26c", EditorTextTools.urlEncode("a b&c"));
        assertEquals("a b&c", EditorTextTools.urlDecode("a+b%26c"));
        assertEquals("4142c3a9", EditorTextTools.hexEncode("ABé"));
        assertEquals("ABé", EditorTextTools.hexDecode("4142 c3a9"));
        assertEquals(null, EditorTextTools.hexDecode("abc"));
        assertEquals("\\u0041\\u00e9", EditorTextTools.unicodeEscape("Aé"));
        assertEquals("Aé", EditorTextTools.unicodeUnescape("\\u0041\\u00e9"));
    }

    @Test
    public void togglesLineCommentsForLineAndBlockSyntax() {
        assertEquals("  // a\n  // b", EditorTextTools.toggleLineComments("  a\n  b", "//", ""));
        assertEquals("  a\n  b", EditorTextTools.toggleLineComments("  // a\n  // b", "//", ""));
        assertEquals("  <!-- <x> -->", EditorTextTools.toggleLineComments("  <x>", "<!--", "-->"));
        assertEquals("  <x>", EditorTextTools.toggleLineComments("  <!-- <x> -->", "<!--", "-->"));
        assertEquals("  /* a */", EditorTextTools.toggleLineComments("  a", "/*", "*/"));
    }

    @Test
    public void escapesAndUnescapesXml() {
        String raw = "a < b && c > \"d\" 'e'";
        String escaped = EditorTextTools.xmlEscape(raw);
        assertEquals("a &lt; b &amp;&amp; c &gt; &quot;d&quot; &apos;e&apos;", escaped);
        assertEquals(raw, EditorTextTools.xmlUnescape(escaped));
    }

    @Test
    public void escapesAndUnescapesJson() {
        String raw = "line1\nline2\t\"quoted\" \\ slash";
        String escaped = EditorTextTools.jsonEscape(raw);
        assertEquals("line1\\nline2\\t\\\"quoted\\\" \\\\ slash", escaped);
        assertEquals(raw, EditorTextTools.jsonUnescape(escaped));
    }
}
