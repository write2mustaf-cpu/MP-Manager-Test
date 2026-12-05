package io.github.abdurazaaqmohammed.feature.clonestudio;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;

import io.github.abdurazaaqmohammed.feature.apk.ApkCloneOptions;
import io.github.abdurazaaqmohammed.utils.ApkZipAlignUtil;
import mt.modder.hub.apkCloner.util.ApkCloner;

/** Real execution layer behind the Clone Studio dashboard. */
public final class CloneStudioEngine {

    public static final int ERROR = 2;
    public static final int WARNING = 1;
    public static final int INFO = 0;

    public static final String INVALID_PACKAGE = "invalid_package";
    public static final String SAME_AS_ORIGINAL = "same_as_original";
    public static final String INSTALLED = "installed";
    public static final String WORKING_MISSING = "working_missing";
    public static final String WORKING_INVALID = "working_invalid";
    public static final String ORIGINAL_CHANGED = "original_changed";
    public static final String PACKAGE_PENDING = "package_pending";
    public static final String UNSIGNED = "unsigned";
    public static final String LABEL_EMPTY = "label_empty";

    public static final class Issue {
        public final String code;
        public final int severity;
        public final String detail;

        Issue(String code, int severity, String detail) {
            this.code = code;
            this.severity = severity;
            this.detail = detail;
        }
    }

    public static final class Analysis {
        public String packageName;
        public String versionName;
        public long versionCode;
        public String label;
        public int activities;
        public int permissions;
        public int dexCount;
        public int entryCount;
        public long size;
        public boolean signed;

        public String summary() {
            return packageName + " • v" + versionName + " (" + versionCode + ")\n"
                    + activities + " activities • " + permissions + " permissions\n"
                    + dexCount + " dex • " + entryCount + " entries • " + formatSize(size)
                    + (signed ? " • signed" : " • unsigned");
        }
    }

    private CloneStudioEngine() {}

    public static Analysis analyze(Context context, File apk) throws IOException {
        Analysis a = new Analysis();
        a.size = apk.length();
        PackageManager pm = context.getPackageManager();
        PackageInfo pi = pm.getPackageArchiveInfo(apk.getAbsolutePath(),
                PackageManager.GET_PERMISSIONS | PackageManager.GET_ACTIVITIES);
        if (pi == null) throw new IOException("Not a readable APK");
        a.packageName = pi.packageName;
        a.versionName = pi.versionName == null ? "?" : pi.versionName;
        a.versionCode = android.os.Build.VERSION.SDK_INT >= 28
                ? pi.getLongVersionCode() : pi.versionCode;
        a.activities = pi.activities == null ? 0 : pi.activities.length;
        a.permissions = pi.requestedPermissions == null ? 0 : pi.requestedPermissions.length;
        if (pi.applicationInfo != null) {
            pi.applicationInfo.sourceDir = apk.getAbsolutePath();
            pi.applicationInfo.publicSourceDir = apk.getAbsolutePath();
            a.label = pi.applicationInfo.loadLabel(pm).toString();
        }
        try (ZipFile zf = new ZipFile(apk)) {
            List<? extends ZipEntry> entries = Collections.list(zf.entries());
            a.entryCount = entries.size();
            for (ZipEntry e : entries) {
                String name = e.getName();
                if (name.matches("classes[0-9]*\\.dex")) a.dexCount++;
                String upper = name.toUpperCase(Locale.ROOT);
                if (upper.startsWith("META-INF/") && (upper.endsWith(".RSA")
                        || upper.endsWith(".DSA") || upper.endsWith(".EC"))) a.signed = true;
            }
        }
        return a;
    }

    public static List<Issue> validate(Context context, CloneProject project, String targetPackage) {
        List<Issue> issues = new ArrayList<>();
        String target = CloneProject.normalizePackage(targetPackage);
        if (!ApkCloneOptions.isValidPackage(target)) {
            issues.add(new Issue(INVALID_PACKAGE, ERROR, target));
        }
        if (project.getOriginalPackage() != null
                && project.getOriginalPackage().equals(target)) {
            issues.add(new Issue(SAME_AS_ORIGINAL, ERROR, target));
        }
        if (!project.workingApk.isFile()) {
            issues.add(new Issue(WORKING_MISSING, ERROR, project.workingApk.getAbsolutePath()));
        } else if (!isReadableApk(project.workingApk)) {
            issues.add(new Issue(WORKING_INVALID, ERROR, project.workingApk.getAbsolutePath()));
        }
        if (isInstalled(context, target)) {
            issues.add(new Issue(INSTALLED, ERROR, target));
        }
        if (project.originalChanged()) {
            issues.add(new Issue(ORIGINAL_CHANGED, WARNING, project.originalApk.getAbsolutePath()));
        }
        if (project.getCurrentPackage() != null
                && !project.getCurrentPackage().equals(target)) {
            issues.add(new Issue(PACKAGE_PENDING, INFO, project.getCurrentPackage() + " → " + target));
        }
        if (project.workingApk.isFile() && !hasSignature(project.workingApk)) {
            issues.add(new Issue(UNSIGNED, INFO, ""));
        }
        if (project.getAppLabel() == null || project.getAppLabel().trim().isEmpty()) {
            issues.add(new Issue(LABEL_EMPTY, INFO, ""));
        }
        return issues;
    }

    public static boolean hasErrors(List<Issue> issues) {
        for (Issue i : issues) if (i.severity == ERROR) return true;
        return false;
    }

    public static boolean isInstalled(Context context, String pkg) {
        if (pkg == null || pkg.isEmpty()) return false;
        try {
            context.getPackageManager().getPackageInfo(pkg, 0);
            return true;
        } catch (Exception ignored) {
            return false;
        }
    }

    public static boolean isReadableApk(File apk) {
        try (ZipFile zf = new ZipFile(apk)) {
            return zf.getEntry("AndroidManifest.xml") != null
                    && zf.getEntry("resources.arsc") != null;
        } catch (Exception ignored) {
            return false;
        }
    }

    public static boolean hasSignature(File apk) {
        try (ZipFile zf = new ZipFile(apk)) {
            for (ZipEntry e : Collections.list(zf.entries())) {
                String n = e.getName().toUpperCase(Locale.ROOT);
                if (n.startsWith("META-INF/") && (n.endsWith(".RSA")
                        || n.endsWith(".DSA") || n.endsWith(".EC"))) return true;
            }
        } catch (Exception ignored) {}
        return false;
    }

    public static File applyIdentity(Context context, File working, String oldPackage,
                                     String newPackage, String label, File output) throws Exception {
        if (output.exists() && !output.delete()) throw new IOException("Cannot replace output");
        File parent = output.getParentFile();
        if (parent != null) parent.mkdirs();
        ApkCloner cloner = new ApkCloner(context, new ApkCloner.ApkClonerCallBack() {
            @Override public void onMessage(String msg) {}
            @Override public void onProgress(int progress, int total) {}
        });
        cloner.setPath(working.getAbsolutePath(), oldPackage, newPackage);
        cloner.setOutputPath(output.getAbsolutePath());
        cloner.setAppLabel(label);
        cloner.processApk();
        if (!output.isFile() || output.length() == 0) throw new IOException("Clone produced no APK");
        return output;
    }

    public static List<String> listXmlEntries(File apk) throws IOException {
        List<String> out = new ArrayList<>();
        try (ZipFile zf = new ZipFile(apk)) {
            for (ZipEntry e : Collections.list(zf.entries())) {
                String n = e.getName();
                if (!e.isDirectory() && n.toLowerCase(Locale.ROOT).endsWith(".xml")
                        && !"AndroidManifest.xml".equals(n)) {
                    out.add(n);
                    if (out.size() >= 800) break;
                }
            }
        }
        Collections.sort(out);
        return out;
    }

    public static File extractEntry(File apk, String entry, File output) throws IOException {
        try (ZipFile zf = new ZipFile(apk)) {
            ZipEntry e = zf.getEntry(entry);
            if (e == null) throw new IOException("Entry not found: " + entry);
            try (InputStream in = zf.getInputStream(e);
                 FileOutputStream out = new FileOutputStream(output)) {
                byte[] buf = new byte[64 * 1024];
                int n;
                while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            }
        }
        return output;
    }

    public static void replaceEntry(File apk, String entry, File replacement, File output) throws IOException {
        Map<String, File> replacements = new HashMap<>();
        replacements.put(entry, replacement);
        ApkZipAlignUtil.rebuildApk(apk, output, replacements, null, null, null);
    }

    public static String formatSize(long bytes) {
        if (bytes < 1024) return bytes + " B";
        if (bytes < 1024L * 1024L) return String.format(Locale.ROOT, "%.1f KB", bytes / 1024.0);
        return String.format(Locale.ROOT, "%.1f MB", bytes / (1024.0 * 1024.0));
    }
}
