package io.github.abdurazaaqmohammed.feature.apk;

import java.io.File;
import java.util.Locale;
import java.util.regex.Pattern;

import mt.modder.hub.apkCloner.util.ApkCloner;

/** Pure validation and naming rules for the Clone APK dialog. */
public final class ApkCloneOptions {

    private static final Pattern PACKAGE = Pattern.compile(
            "^[a-zA-Z][a-zA-Z0-9_]*(\\.[a-zA-Z][a-zA-Z0-9_]*)+$");

    private ApkCloneOptions() {
    }

    public static boolean isValidPackage(String packageName) {
        return packageName != null && packageName.length() <= 255
                && PACKAGE.matcher(packageName).matches();
    }

    public static String suggestedPackage(String originalPackage) {
        return suggestedPackage(originalPackage, 0);
    }

    public static String suggestedPackage(String originalPackage, int mode) {
        if (originalPackage == null || originalPackage.isEmpty()) return "com.example.clone";
        if (mode == 1) return originalPackage + ".clone";
        if (mode == 2) {
            return originalPackage + ".clone" + ((System.nanoTime() & Long.MAX_VALUE) % 1000);
        }
        String suggested = ApkCloner.changeEndCharacter(originalPackage);
        return suggested.equals(originalPackage) ? originalPackage + ".clone" : suggested;
    }

    public static String defaultOutputName(String apkPath) {
        String name = new File(apkPath).getName();
        int dot = name.toLowerCase(Locale.ROOT).lastIndexOf(".apk");
        String base = dot > 0 ? name.substring(0, dot) : name;
        return base + "_clone.apk";
    }

    public static String normalizeOutputName(String name) {
        if (name == null) return null;
        String trimmed = name.trim();
        if (trimmed.isEmpty() || trimmed.contains("/") || trimmed.contains("\\")) return null;
        if (!trimmed.toLowerCase(Locale.ROOT).endsWith(".apk")) trimmed += ".apk";
        return isValidOutputName(trimmed) ? trimmed : null;
    }

    public static boolean isValidOutputName(String name) {
        if (name == null || name.length() <= 4 || ".".equals(name) || "..".equals(name)) return false;
        if (name.contains("/") || name.contains("\\")) return false;
        return name.toLowerCase(Locale.ROOT).endsWith(".apk");
    }
}
