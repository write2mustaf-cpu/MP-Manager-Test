package io.github.abdurazaaqmohammed.feature.apk;

import static org.junit.Assert.assertEquals;

import org.junit.Test;

public class DialogUiDigitsTest {

    @Test
    public void normalizesArabicIndicDigits() {
        assertEquals("0123456789", DialogUi.normalizeDigits("٠١٢٣٤٥٦٧٨٩"));
    }

    @Test
    public void normalizesExtendedArabicIndicDigits() {
        assertEquals("0123456789", DialogUi.normalizeDigits("۰۱۲۳۴۵۶۷۸۹"));
    }

    @Test
    public void keepsAsciiAndSeparators() {
        assertEquals("-12.5", DialogUi.normalizeDigits("-12.5"));
    }

    @Test
    public void parsesArabicIndicNumbers() {
        assertEquals(42, DialogUi.parseInt("٤٢", -1));
        assertEquals(1.5f, DialogUi.parseFloat("١.٥", -1f), 0.001f);
    }
}
