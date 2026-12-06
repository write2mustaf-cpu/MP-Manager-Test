package io.github.abdurazaaqmohammed.feature.clonestudio;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;

import org.json.JSONArray;
import org.json.JSONObject;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

import io.github.abdurazaaqmohammed.feature.apk.ApkCloneOptions;

/** Durable workspace for one Clone Studio project. */
public final class CloneProject {

    public static final String METADATA_NAME = "project.json";
    private static final int MAX_SNAPSHOTS = 30;

    public static final class Snapshot {
        public final String file;
        public final String label;
        public final long createdAt;

        Snapshot(String file, String label, long createdAt) {
            this.file = file;
            this.label = label;
            this.createdAt = createdAt;
        }
    }

    public final File directory;
    public final File originalApk;
    public final File workingApk;
    public final File snapshotsDir;
    public final File buildDir;
    public final File cacheDir;
    private final File metadataFile;

    private String sourcePath;
    private String originalPackage;
    private String currentPackage;
    private String targetPackage;
    private String appLabel;
    private String appName;
    private String displayName;
    private String originalSha256;
    private long createdAt;
    private long updatedAt;
    private int editCount;
    private final List<Snapshot> snapshots = new ArrayList<>();

    private CloneProject(File directory, File source) {
        this.directory = directory;
        this.originalApk = new File(directory, "original.apk");
        this.workingApk = new File(directory, "working.apk");
        this.snapshotsDir = new File(directory, "snapshots");
        this.buildDir = new File(directory, "build");
        this.cacheDir = new File(directory, "cache");
        this.metadataFile = new File(directory, METADATA_NAME);
        this.sourcePath = source == null ? "" : source.getAbsolutePath();
    }

    public static File root(Context context) {
        return new File(context.getFilesDir(), "clone_studio");
    }

    public static List<CloneProject> list(Context context) {
        List<CloneProject> out = new ArrayList<>();
        File[] dirs = root(context).listFiles();
        if (dirs == null) return out;
        for (File dir : dirs) {
            if (!dir.isDirectory()) continue;
            CloneProject p = new CloneProject(dir, null);
            if (!p.metadataFile.isFile()) continue;
            try {
                p.load();
                if (p.workingApk.isFile()) out.add(p);
            } catch (Exception ignored) {
            }
        }
        out.sort((a, b) -> Long.compare(b.updatedAt, a.updatedAt));
        return out;
    }

    public static CloneProject open(Context context, File source) throws Exception {
        if (source == null || !source.isFile()) throw new IOException("APK not found");
        File root = root(context);
        File dir = new File(root, hash(source.getAbsolutePath()));
        CloneProject project = new CloneProject(dir, source);
        if (project.metadataFile.isFile()) {
            project.load();
            if (!project.workingApk.isFile()) throw new IOException("Project working APK is missing");
            return project;
        }
        if (!dir.exists() && !dir.mkdirs()) throw new IOException("Cannot create project folder");
        project.snapshotsDir.mkdirs();
        project.buildDir.mkdirs();
        project.cacheDir.mkdirs();
        copy(source, project.originalApk);
        copy(source, project.workingApk);
        project.originalSha256 = sha256(project.originalApk);
        project.createdAt = project.updatedAt = System.currentTimeMillis();
        project.readPackageInfo(context);
        project.save();
        return project;
    }

    private void readPackageInfo(Context context) throws Exception {
        PackageManager pm = context.getPackageManager();
        PackageInfo info = pm.getPackageArchiveInfo(workingApk.getAbsolutePath(), 0);
        if (info == null) throw new IOException("Not a readable APK");
        if (info.applicationInfo != null) {
            info.applicationInfo.sourceDir = workingApk.getAbsolutePath();
            info.applicationInfo.publicSourceDir = workingApk.getAbsolutePath();
            appName = info.applicationInfo.loadLabel(pm).toString();
        }
        originalPackage = info.packageName;
        currentPackage = info.packageName;
        targetPackage = ApkCloneOptions.suggestedPackage(info.packageName, 0);
        appLabel = appName == null ? "" : appName;
    }

    private void load() throws Exception {
        String json = readText(metadataFile);
        JSONObject o = new JSONObject(json);
        sourcePath = o.optString("sourcePath", "");
        originalPackage = o.optString("originalPackage", "");
        currentPackage = o.optString("currentPackage", originalPackage);
        targetPackage = o.optString("targetPackage", originalPackage);
        appLabel = o.optString("appLabel", "");
        appName = o.optString("appName", "");
        displayName = o.optString("displayName", "");
        originalSha256 = o.optString("originalSha256", "");
        createdAt = o.optLong("createdAt", 0);
        updatedAt = o.optLong("updatedAt", 0);
        editCount = o.optInt("editCount", 0);
        snapshots.clear();
        JSONArray arr = o.optJSONArray("snapshots");
        if (arr != null) {
            for (int i = 0; i < arr.length(); i++) {
                JSONObject s = arr.optJSONObject(i);
                if (s != null) snapshots.add(new Snapshot(
                        s.optString("file"), s.optString("label"), s.optLong("createdAt")));
            }
        }
        snapshotsDir.mkdirs();
        buildDir.mkdirs();
        cacheDir.mkdirs();
    }

    public void save() throws Exception {
        JSONObject o = new JSONObject();
        o.put("sourcePath", sourcePath);
        o.put("originalPackage", originalPackage);
        o.put("currentPackage", currentPackage);
        o.put("targetPackage", targetPackage);
        o.put("appLabel", appLabel);
        o.put("appName", appName);
        o.put("displayName", displayName == null ? "" : displayName);
        o.put("originalSha256", originalSha256);
        o.put("createdAt", createdAt);
        o.put("updatedAt", updatedAt = System.currentTimeMillis());
        o.put("editCount", editCount);
        JSONArray arr = new JSONArray();
        for (Snapshot s : snapshots) {
            JSONObject j = new JSONObject();
            j.put("file", s.file);
            j.put("label", s.label);
            j.put("createdAt", s.createdAt);
            arr.put(j);
        }
        o.put("snapshots", arr);
        writeText(metadataFile, o.toString(2));
    }

    public Snapshot snapshot(String label) throws IOException {
        if (!workingApk.isFile()) throw new IOException("Working APK is missing");
        snapshotsDir.mkdirs();
        String name = "snap-" + System.currentTimeMillis() + ".apk";
        File target = new File(snapshotsDir, name);
        copy(workingApk, target);
        Snapshot snap = new Snapshot(name, label == null ? "" : label, System.currentTimeMillis());
        snapshots.add(snap);
        while (snapshots.size() > MAX_SNAPSHOTS) {
            Snapshot old = snapshots.remove(0);
            File oldFile = new File(snapshotsDir, old.file);
            if (oldFile.isFile()) oldFile.delete();
        }
        editCount++;
        try {
            save();
        } catch (Exception e) {
            throw new IOException(e);
        }
        return snap;
    }

    public boolean undo() throws IOException {
        while (!snapshots.isEmpty()) {
            Snapshot last = snapshots.remove(snapshots.size() - 1);
            File snap = new File(snapshotsDir, last.file);
            if (!snap.isFile()) continue;
            copy(snap, workingApk);
            editCount = Math.max(0, editCount - 1);
            try {
                save();
            } catch (Exception e) {
                throw new IOException(e);
            }
            return true;
        }
        return false;
    }

    public void restore(Snapshot target) throws IOException {
        int index = -1;
        for (int i = 0; i < snapshots.size(); i++) {
            if (snapshots.get(i).file.equals(target.file)) {
                index = i;
                break;
            }
        }
        if (index < 0) throw new IOException("Snapshot not found");
        File snap = new File(snapshotsDir, target.file);
        if (!snap.isFile()) throw new IOException("Snapshot file is missing");
        copy(snap, workingApk);
        int removed = 0;
        while (snapshots.size() > index) {
            Snapshot old = snapshots.remove(snapshots.size() - 1);
            File oldFile = new File(snapshotsDir, old.file);
            if (oldFile.isFile()) oldFile.delete();
            removed++;
        }
        editCount = Math.max(0, editCount - removed);
        try {
            save();
        } catch (Exception e) {
            throw new IOException(e);
        }
    }

    public void deleteAllSnapshots() throws IOException {
        for (Snapshot snap : snapshots) {
            File file = new File(snapshotsDir, snap.file);
            if (file.isFile()) file.delete();
        }
        snapshots.clear();
        try {
            save();
        } catch (Exception e) {
            throw new IOException(e);
        }
    }

    public void adopt(File result, String label) throws IOException {
        if (result == null || !result.isFile()) throw new IOException("Result APK is missing");
        snapshot(label);
        copy(result, workingApk);
        try {
            save();
        } catch (Exception e) {
            throw new IOException(e);
        }
    }

    public void updateIdentity(String newPackage, String newLabel) throws IOException {
        currentPackage = newPackage;
        targetPackage = newPackage;
        appLabel = newLabel == null ? "" : newLabel;
        try {
            save();
        } catch (Exception e) {
            throw new IOException(e);
        }
    }

    public boolean originalChanged() {
        if (originalSha256 == null || originalSha256.isEmpty() || !originalApk.isFile()) return false;
        try {
            return !originalSha256.equals(sha256(originalApk));
        } catch (IOException e) {
            return true;
        }
    }

    public List<Snapshot> snapshots() {
        return new ArrayList<>(snapshots);
    }

    public void delete() {
        deleteTree(directory);
    }

    public File exportZip(File out) throws IOException {
        if (out == null) throw new IOException("Backup path is missing");
        File parent = out.getParentFile();
        if (parent != null) parent.mkdirs();
        try (ZipOutputStream zos = new ZipOutputStream(new FileOutputStream(out))) {
            addToZip(zos, metadataFile, METADATA_NAME);
            addToZip(zos, originalApk, "original.apk");
            addToZip(zos, workingApk, "working.apk");
            for (Snapshot snap : snapshots) {
                File file = new File(snapshotsDir, snap.file);
                if (file.isFile()) addToZip(zos, file, "snapshots/" + snap.file);
            }
        }
        return out;
    }

    private static void copy(InputStream in, OutputStream out) throws IOException {
        byte[] buffer = new byte[65536];
        int read;
        while ((read = in.read(buffer)) != -1) out.write(buffer, 0, read);
    }

    private static void addToZip(ZipOutputStream zos, File file, String name) throws IOException {
        if (file == null || !file.isFile()) return;
        zos.putNextEntry(new ZipEntry(name));
        try (InputStream in = new FileInputStream(file)) {
            copy(in, zos);
        }
        zos.closeEntry();
    }

    public static CloneProject importZip(Context context, InputStream in) throws IOException {
        File root = root(context);
        if (!root.exists() && !root.mkdirs()) throw new IOException("Cannot create project folder");
        File dir = new File(root, "import-" + System.currentTimeMillis());
        if (!dir.mkdirs()) throw new IOException("Cannot create import folder");
        try (ZipInputStream zis = new ZipInputStream(in)) {
            byte[] buffer = new byte[65536];
            ZipEntry entry;
            while ((entry = zis.getNextEntry()) != null) {
                if (entry.isDirectory()) continue;
                String name = entry.getName().replace('\\', '/');
                if (name.isEmpty()) continue;
                if (name.startsWith("/") || name.contains("..")) {
                    throw new IOException("Unsafe backup entry");
                }
                File target = new File(dir, name);
                String base = dir.getCanonicalPath() + File.separator;
                if (!target.getCanonicalPath().startsWith(base)) {
                    throw new IOException("Unsafe backup path");
                }
                File parent = target.getParentFile();
                if (parent != null && !parent.exists() && !parent.mkdirs()) {
                    throw new IOException("Cannot create backup folder");
                }
                try (OutputStream os = new FileOutputStream(target)) {
                    int read;
                    while ((read = zis.read(buffer)) != -1) os.write(buffer, 0, read);
                }
            }
        } catch (IOException e) {
            deleteTree(dir);
            throw e;
        }
        CloneProject project = new CloneProject(dir, null);
        try {
            if (!project.metadataFile.isFile() || !project.workingApk.isFile()
                    || !project.originalApk.isFile()) {
                throw new IOException("Backup is missing project files");
            }
            project.load();
            project.save();
            return project;
        } catch (Exception e) {
            deleteTree(dir);
            throw new IOException(e);
        }
    }

    public long totalSize() {
        return sizeOf(directory);
    }

    public String getName() {
        if (displayName != null && !displayName.trim().isEmpty()) return displayName;
        if (appName != null && !appName.trim().isEmpty()) return appName;
        if (appLabel != null && !appLabel.trim().isEmpty()) return appLabel;
        return currentPackage == null ? "Project" : currentPackage;
    }

    public void rename(String name) throws Exception {
        String trimmed = name == null ? "" : name.trim();
        if (trimmed.isEmpty()) throw new IOException("Project name is empty");
        displayName = trimmed;
        save();
    }

    public CloneProject duplicate(Context context, String name) throws Exception {
        File root = root(context);
        File dir = new File(root, "copy-" + System.currentTimeMillis());
        if (!dir.mkdirs()) throw new IOException("Cannot create copy folder");
        try {
            CloneProject duplicate = new CloneProject(dir, null);
            duplicate.sourcePath = sourcePath;
            duplicate.originalPackage = originalPackage;
            duplicate.currentPackage = currentPackage;
            duplicate.targetPackage = targetPackage;
            duplicate.appLabel = appLabel;
            duplicate.appName = appName;
            duplicate.displayName = name == null ? getName() : name.trim();
            duplicate.originalSha256 = originalSha256;
            duplicate.createdAt = duplicate.updatedAt = System.currentTimeMillis();
            duplicate.editCount = 0;
            duplicate.snapshots.addAll(snapshots);
            duplicate.snapshotsDir.mkdirs();
            duplicate.buildDir.mkdirs();
            duplicate.cacheDir.mkdirs();
            copy(originalApk, duplicate.originalApk);
            copy(workingApk, duplicate.workingApk);
            for (Snapshot s : snapshots) {
                File from = new File(snapshotsDir, s.file);
                if (from.isFile()) copy(from, new File(duplicate.snapshotsDir, s.file));
            }
            duplicate.save();
            return duplicate;
        } catch (Exception e) {
            deleteTree(dir);
            throw e;
        }
    }

    private static void deleteTree(File file) {
        if (file == null || !file.exists()) return;
        File[] children = file.listFiles();
        if (children != null) for (File child : children) deleteTree(child);
        file.delete();
    }

    private static long sizeOf(File file) {
        if (file == null || !file.exists()) return 0;
        if (file.isFile()) return file.length();
        long total = 0;
        File[] children = file.listFiles();
        if (children != null) for (File child : children) total += sizeOf(child);
        return total;
    }

    public String getSourcePath() { return sourcePath; }
    public long getCreatedAt() { return createdAt; }
    public long getUpdatedAt() { return updatedAt; }
    public String getOriginalPackage() { return originalPackage; }
    public String getCurrentPackage() { return currentPackage; }
    public String getTargetPackage() { return targetPackage; }
    public String getAppLabel() { return appLabel; }
    public String getAppName() { return appName; }
    public int getEditCount() { return editCount; }

    public void setTargetPackage(String value) { targetPackage = value; }
    public void setAppLabel(String value) { appLabel = value; }
    public void setAppName(String value) { appName = value; }

    public static String suggestedPackage(String original) {
        return ApkCloneOptions.suggestedPackage(original, 0);
    }

    public static String normalizePackage(String value) {
        return value == null ? "" : value.trim().toLowerCase(Locale.ROOT);
    }

    private static String hash(String value) throws Exception {
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        byte[] out = digest.digest(value.getBytes(StandardCharsets.UTF_8));
        StringBuilder sb = new StringBuilder();
        for (byte b : out) sb.append(String.format(Locale.ROOT, "%02x", b));
        return sb.toString();
    }

    public static String sha256(File file) throws IOException {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            try (InputStream in = new FileInputStream(file)) {
                byte[] buf = new byte[64 * 1024];
                int n;
                while ((n = in.read(buf)) > 0) digest.update(buf, 0, n);
            }
            StringBuilder sb = new StringBuilder();
            for (byte b : digest.digest()) sb.append(String.format(Locale.ROOT, "%02x", b));
            return sb.toString();
        } catch (Exception e) {
            throw new IOException(e);
        }
    }

    public static void copy(File from, File to) throws IOException {
        File parent = to.getParentFile();
        if (parent != null) parent.mkdirs();
        try (InputStream in = new FileInputStream(from);
             OutputStream out = new FileOutputStream(to)) {
            byte[] buf = new byte[64 * 1024];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        }
    }

    private static String readText(File file) throws IOException {
        try (InputStream in = new FileInputStream(file)) {
            byte[] data = new byte[(int) file.length()];
            int off = 0;
            while (off < data.length) {
                int n = in.read(data, off, data.length - off);
                if (n < 0) break;
                off += n;
            }
            return new String(data, 0, off, StandardCharsets.UTF_8);
        }
    }

    private static void writeText(File file, String text) throws IOException {
        try (OutputStream out = new FileOutputStream(file)) {
            out.write(text.getBytes(StandardCharsets.UTF_8));
        }
    }
}
