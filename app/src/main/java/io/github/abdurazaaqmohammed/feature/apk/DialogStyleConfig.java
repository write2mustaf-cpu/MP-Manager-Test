package io.github.abdurazaaqmohammed.feature.apk;

/** Appearance fields applied by the injected engine after the dialog is shown. */
public final class DialogStyleConfig {
    public float titleSizeSp;
    public float msgSizeSp;
    public float btnSizeSp;
    public int titleGravity = -1;
    public int msgGravity = -1;
    public boolean titleBold;
    public boolean msgBold;
    public boolean btnAllCaps;
    public float dimAmount = -1f;
    public int dialogGravity = -1;
    public int dialogWidthDp;
    public int dialogHeightDp;
    public String iconBase64;

    public void copyFrom(OverlayInjectorUtil.DialogOptions options) {
        if (options == null) return;
        titleSizeSp = options.titleSizeSp;
        msgSizeSp = options.msgSizeSp;
        btnSizeSp = options.btnSizeSp;
        titleGravity = options.titleGravity;
        msgGravity = options.msgGravity;
        titleBold = options.titleBold;
        msgBold = options.msgBold;
        btnAllCaps = options.btnAllCaps;
        dimAmount = options.dimAmount;
        dialogGravity = options.dialogGravity;
        dialogWidthDp = options.dialogWidthDp;
        dialogHeightDp = options.dialogHeightDp;
        iconBase64 = options.iconBase64;
    }

    public void applyTo(OverlayInjectorUtil.DialogOptions options) {
        if (options == null) return;
        options.titleSizeSp = titleSizeSp;
        options.msgSizeSp = msgSizeSp;
        options.btnSizeSp = btnSizeSp;
        options.titleGravity = titleGravity;
        options.msgGravity = msgGravity;
        options.titleBold = titleBold;
        options.msgBold = msgBold;
        options.btnAllCaps = btnAllCaps;
        options.dimAmount = dimAmount;
        options.dialogGravity = dialogGravity;
        options.dialogWidthDp = dialogWidthDp;
        options.dialogHeightDp = dialogHeightDp;
        options.iconBase64 = iconBase64;
    }

    public boolean isEmpty() {
        return titleSizeSp <= 0 && msgSizeSp <= 0 && btnSizeSp <= 0
                && titleGravity < 0 && msgGravity < 0
                && !titleBold && !msgBold && !btnAllCaps
                && dimAmount < 0 && dialogGravity < 0
                && dialogWidthDp <= 0 && dialogHeightDp <= 0
                && (iconBase64 == null || iconBase64.isEmpty());
    }

    public void clear() {
        titleSizeSp = 0;
        msgSizeSp = 0;
        btnSizeSp = 0;
        titleGravity = -1;
        msgGravity = -1;
        titleBold = false;
        msgBold = false;
        btnAllCaps = false;
        dimAmount = -1f;
        dialogGravity = -1;
        dialogWidthDp = 0;
        dialogHeightDp = 0;
        iconBase64 = null;
    }
}
