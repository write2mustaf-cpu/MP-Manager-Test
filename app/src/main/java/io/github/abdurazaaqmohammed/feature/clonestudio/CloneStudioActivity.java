package io.github.abdurazaaqmohammed.feature.clonestudio;

import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.text.Editable;
import android.text.TextWatcher;
import android.view.View;
import android.widget.ArrayAdapter;
import android.widget.ImageView;
import android.widget.ListView;
import android.widget.TextView;

import androidx.appcompat.app.AlertDialog;
import androidx.core.content.FileProvider;

import com.google.android.material.appbar.MaterialToolbar;
import com.google.android.material.dialog.MaterialAlertDialogBuilder;
import com.google.android.material.textfield.TextInputEditText;
import com.google.android.material.textfield.TextInputLayout;

import java.io.File;
import java.text.DateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Date;
import java.util.List;
import java.util.Locale;

import io.github.abdurazaaqmohammed.MPManager.R;
import io.github.abdurazaaqmohammed.feature.apk.ApkCloneOptions;
import io.github.abdurazaaqmohammed.feature.apk.ApkIconHelper;
import io.github.abdurazaaqmohammed.feature.apk.ArscEditorActivity;
import io.github.abdurazaaqmohammed.feature.apk.InstallUtil;
import io.github.abdurazaaqmohammed.feature.apk.SignWrapper;
import io.github.abdurazaaqmohammed.feature.dex.DexBrowserActivity;
import io.github.abdurazaaqmohammed.ui.common.base.BaseActivity;
import io.github.abdurazaaqmohammed.ui.editor.CompareZipDialog;
import io.github.abdurazaaqmohammed.ui.editor.TextEditorActivity;
import io.github.abdurazaaqmohammed.ui.main.MainActivity;
import io.github.abdurazaaqmohammed.util.io.FileUtils;
import io.github.abdurazaaqmohammed.util.io.ProgressManager;
import io.github.abdurazaaqmohammed.util.misc.AppExecutors;

/** Full Clone Studio workspace: identity, internals, history, validation and signed builds. */
public class CloneStudioActivity extends BaseActivity {

    public static final String EXTRA_APK_PATH = "apk_path";

    private static final int REQ_ARSC = 7311;
    private static final int REQ_XML = 7312;
    private static final int REQ_IMPORT = 7313;

    private CloneProject project;
    private CloneStudioEngine.Analysis analysis;
    private TextInputEditText packageInput;
    private TextInputEditText labelInput;
    private TextInputLayout packageLayout;
    private TextView appName;
    private TextView sourcePackage;
    private TextView analysisView;
    private TextView status;
    private TextView history;
    private ImageView icon;

    private volatile long lastWorkingStamp;
    private volatile boolean busy;
    private String pendingArscEntry;
    private String pendingXmlEntry;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_clone_studio);
        MaterialToolbar toolbar = findViewById(R.id.studio_toolbar);
        toolbar.setNavigationOnClickListener(v -> finish());

        icon = findViewById(R.id.studio_app_icon);
        appName = findViewById(R.id.studio_app_name);
        sourcePackage = findViewById(R.id.studio_source_package);
        analysisView = findViewById(R.id.studio_analysis);
        packageInput = findViewById(R.id.studio_package_input);
        labelInput = findViewById(R.id.studio_label_input);
        packageLayout = findViewById(R.id.studio_package_layout);
        status = findViewById(R.id.studio_status);
        history = findViewById(R.id.studio_history);

        findViewById(R.id.studio_apply_identity).setOnClickListener(v -> applyIdentity());
        findViewById(R.id.studio_change_icon).setOnClickListener(v -> openIconEditor());
        findViewById(R.id.studio_open_internals).setOnClickListener(v -> openInternals());
        findViewById(R.id.studio_open_resources).setOnClickListener(v -> openResources());
        findViewById(R.id.studio_open_manifest).setOnClickListener(v -> openManifest());
        findViewById(R.id.studio_open_dex).setOnClickListener(v -> openDex());
        findViewById(R.id.studio_open_xml).setOnClickListener(v -> chooseXml());
        findViewById(R.id.studio_open_dialogs).setOnClickListener(v -> openOverlayEditor());
        findViewById(R.id.studio_scan_ui).setOnClickListener(v -> scanUi());
        findViewById(R.id.studio_snapshot).setOnClickListener(v -> takeSnapshot());
        findViewById(R.id.studio_undo).setOnClickListener(v -> undo());
        findViewById(R.id.studio_snapshots).setOnClickListener(v -> showSnapshots());
        findViewById(R.id.studio_compare).setOnClickListener(v -> compare());
        findViewById(R.id.studio_validate).setOnClickListener(v -> validate());
        findViewById(R.id.studio_backup).setOnClickListener(v -> exportBackup());
        findViewById(R.id.studio_import).setOnClickListener(v -> importProject());
        findViewById(R.id.studio_rename).setOnClickListener(v -> renameProject());
        findViewById(R.id.studio_duplicate).setOnClickListener(v -> duplicateProject());
        findViewById(R.id.studio_projects).setOnClickListener(v -> openProjects());
        findViewById(R.id.studio_export).setOnClickListener(v -> exportWorking());
        findViewById(R.id.studio_delete).setOnClickListener(v -> deleteProject());
        findViewById(R.id.studio_build).setOnClickListener(v -> confirmBuild());

        String path = getIntent() == null ? null : getIntent().getStringExtra(EXTRA_APK_PATH);
        if (path == null || path.isEmpty()) {
            status.setText(R.string.clone_studio_no_file);
            setEnabled(false);
            return;
        }
        load(new File(path));
    }

    private void setEnabled(boolean enabled) {
        int[] ids = {
                R.id.studio_apply_identity, R.id.studio_change_icon,
                R.id.studio_open_internals, R.id.studio_open_resources,
                R.id.studio_open_manifest, R.id.studio_open_dex,
                R.id.studio_open_xml, R.id.studio_open_dialogs, R.id.studio_scan_ui,
                R.id.studio_snapshot, R.id.studio_undo, R.id.studio_snapshots,
                R.id.studio_compare, R.id.studio_validate, R.id.studio_build,
                R.id.studio_projects, R.id.studio_export, R.id.studio_delete,
                R.id.studio_backup, R.id.studio_import, R.id.studio_rename,
                R.id.studio_duplicate
        };
        for (int id : ids) {
            View v = findViewById(id);
            if (v != null) v.setEnabled(enabled);
        }
        packageInput.setEnabled(enabled);
        labelInput.setEnabled(enabled);
    }

    private void load(File source) {
        ProgressManager progress = beginLoad();
        AppExecutors.io().execute(() -> {
            try {
                CloneProject p = CloneProject.open(this, source);
                CloneStudioEngine.Analysis a = CloneStudioEngine.analyze(this, p.workingApk);
                AppExecutors.runOnUiIfAlive(this, () -> finishLoad(p, a, progress));
            } catch (Exception e) {
                failLoad(progress, e);
            }
        });
    }

    private void openProject(CloneProject p) {
        ProgressManager progress = beginLoad();
        AppExecutors.io().execute(() -> {
            try {
                CloneStudioEngine.Analysis a = CloneStudioEngine.analyze(this, p.workingApk);
                AppExecutors.runOnUiIfAlive(this, () -> finishLoad(p, a, progress));
            } catch (Exception e) {
                failLoad(progress, e);
            }
        });
    }

    private ProgressManager beginLoad() {
        setEnabled(false);
        status.setText(R.string.clone_studio_loading);
        busy = true;
        ProgressManager progress = new ProgressManager(this, true).show();
        progress.setText(getString(R.string.clone_studio_analyzing));
        return progress;
    }

    private void finishLoad(CloneProject p, CloneStudioEngine.Analysis a, ProgressManager progress) {
        project = p;
        analysis = a;
        progress.dismiss();
        busy = false;
        bind();
    }

    private void failLoad(ProgressManager progress, Exception e) {
        AppExecutors.runOnUiIfAlive(this, () -> {
            progress.dismiss();
            busy = false;
            status.setText(getString(R.string.clone_studio_project_error) + "\n" + e.getMessage());
            setEnabled(false);
        });
    }

    private void bind() {
        if (project == null) return;
        appName.setText(project.getName());
        sourcePackage.setText(project.getOriginalPackage() + "  →  " + project.getTargetPackage());
        analysisView.setText(analysis == null ? "" : analysis.summary());
        packageInput.setText(project.getTargetPackage());
        labelInput.setText(project.getAppLabel());
        icon.setImageDrawable(ApkIconHelper.getApkIcon(this, project.workingApk.getAbsolutePath()));
        lastWorkingStamp = project.workingApk.lastModified();
        status.setText(getString(R.string.clone_studio_ready) + "\n"
                + getString(R.string.clone_studio_project_path, project.directory.getAbsolutePath()));
        refreshHistory();
        setEnabled(true);
    }

    private void refreshHistory() {
        if (project == null) return;
        history.setText(getString(R.string.clone_studio_history,
                project.snapshots().size(), project.getEditCount()));
    }

    private void refreshAsync() {
        if (project == null) return;
        AppExecutors.io().execute(() -> {
            try {
                CloneStudioEngine.Analysis a = CloneStudioEngine.analyze(this, project.workingApk);
                AppExecutors.runOnUiIfAlive(this, () -> {
                    analysis = a;
                    analysisView.setText(a.summary());
                    appName.setText(project.getName());
                    sourcePackage.setText(project.getOriginalPackage() + "  →  " + project.getTargetPackage());
                    icon.setImageDrawable(ApkIconHelper.getApkIcon(this, project.workingApk.getAbsolutePath()));
                    lastWorkingStamp = project.workingApk.lastModified();
                    refreshHistory();
                });
            } catch (Exception ignored) {}
        });
    }

    private String target() {
        return CloneProject.normalizePackage(packageInput.getText() == null
                ? "" : packageInput.getText().toString());
    }

    private String label() {
        return labelInput.getText() == null ? "" : labelInput.getText().toString().trim();
    }

    private void applyIdentity() {
        if (project == null || busy) return;
        final String target = target();
        final String label = label();
        packageLayout.setError(null);
        if (!ApkCloneOptions.isValidPackage(target)) {
            packageLayout.setError(getString(R.string.clone_studio_invalid_package));
            return;
        }
        if (target.equals(project.getOriginalPackage())) {
            packageLayout.setError(getString(R.string.clone_studio_same_package));
            return;
        }
        if (CloneStudioEngine.isInstalled(this, target)) {
            packageLayout.setError(getString(R.string.clone_studio_installed));
            return;
        }
        busy = true;
        setEnabled(false);
        status.setText(R.string.clone_studio_apply_running);
        ProgressManager progress = new ProgressManager(this, true).show();
        progress.setText(getString(R.string.clone_studio_apply_running));
        final String old = project.getCurrentPackage();
        AppExecutors.io().execute(() -> {
            File temp = new File(project.cacheDir, "identity-" + System.currentTimeMillis() + ".apk");
            try {
                project.snapshot(getString(R.string.clone_studio_snapshot_identity));
                CloneStudioEngine.applyIdentity(this, project.workingApk, old, target, label, temp);
                CloneProject.copy(temp, project.workingApk);
                project.updateIdentity(target, label);
                AppExecutors.runOnUiIfAlive(this, () -> {
                    progress.dismiss();
                    busy = false;
                    lastWorkingStamp = project.workingApk.lastModified();
                    status.setText(R.string.clone_studio_apply_done);
                    setEnabled(true);
                    refreshHistory();
                    refreshAsync();
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    progress.dismiss();
                    busy = false;
                    status.setText(getString(R.string.clone_studio_apply_failed) + "\n" + e.getMessage());
                    setEnabled(true);
                });
            } finally {
                if (temp.isFile()) temp.delete();
            }
        });
    }

    private void takeSnapshot() {
        if (project == null || busy) return;
        busy = true;
        AppExecutors.io().execute(() -> {
            try {
                project.snapshot(getString(R.string.clone_studio_snapshot_before));
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    status.setText(R.string.clone_studio_snapshot_done);
                    refreshHistory();
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    status.setText(getString(R.string.clone_studio_snapshot_failed) + "\n" + e.getMessage());
                });
            }
        });
    }

    private void showSnapshots() {
        if (project == null || busy) return;
        List<CloneProject.Snapshot> ordered = new ArrayList<>(project.snapshots());
        Collections.reverse(ordered);
        long total = 0;
        for (CloneProject.Snapshot snap : ordered) {
            File file = new File(project.snapshotsDir, snap.file);
            if (file.isFile()) total += file.length();
        }
        View content = getLayoutInflater().inflate(R.layout.dialog_snapshots, null);
        TextView summary = content.findViewById(R.id.snapshots_summary);
        ListView list = content.findViewById(R.id.snapshots_list);
        TextView empty = content.findViewById(R.id.snapshots_empty);
        summary.setText(getString(R.string.clone_studio_snapshots_summary,
                ordered.size(), CloneStudioEngine.formatSize(total)));
        DateFormat format = DateFormat.getDateTimeInstance(DateFormat.SHORT, DateFormat.SHORT,
                Locale.getDefault());
        String[] labels = new String[ordered.size()];
        for (int i = 0; i < ordered.size(); i++) {
            CloneProject.Snapshot snap = ordered.get(i);
            String label = snap.label == null || snap.label.trim().isEmpty()
                    ? getString(R.string.clone_studio_snapshot_unknown) : snap.label;
            File file = new File(project.snapshotsDir, snap.file);
            labels[i] = getString(R.string.clone_studio_snapshot_item, label,
                    format.format(new Date(snap.createdAt)),
                    CloneStudioEngine.formatSize(file.isFile() ? file.length() : 0));
        }
        ArrayAdapter<String> adapter = new ArrayAdapter<>(this,
                android.R.layout.simple_list_item_1, labels);
        list.setAdapter(adapter);
        empty.setVisibility(ordered.isEmpty() ? View.VISIBLE : View.GONE);
        list.setVisibility(ordered.isEmpty() ? View.GONE : View.VISIBLE);
        MaterialAlertDialogBuilder builder = new MaterialAlertDialogBuilder(this)
                .setTitle(R.string.clone_studio_snapshots_title)
                .setView(content)
                .setNegativeButton(android.R.string.cancel, null);
        if (!ordered.isEmpty()) {
            builder.setNeutralButton(R.string.clone_studio_delete_all_snapshots,
                    (d, w) -> confirmDeleteAllSnapshots());
        }
        AlertDialog dialog = builder.create();
        list.setOnItemClickListener((parent, view, position, id) -> {
            if (position < 0 || position >= ordered.size()) return;
            CloneProject.Snapshot selected = ordered.get(position);
            dialog.dismiss();
            confirmRestore(selected);
        });
        dialog.show();
    }

    private void confirmRestore(CloneProject.Snapshot snap) {
        String label = snap.label == null || snap.label.trim().isEmpty()
                ? getString(R.string.clone_studio_snapshot_unknown) : snap.label;
        new MaterialAlertDialogBuilder(this)
                .setTitle(R.string.clone_studio_restore_title)
                .setMessage(getString(R.string.clone_studio_restore_message) + "\n\n" + label)
                .setPositiveButton(R.string.clone_studio_restore, (d, w) -> restoreSnapshot(snap))
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void restoreSnapshot(CloneProject.Snapshot snap) {
        if (project == null || busy) return;
        busy = true;
        setEnabled(false);
        status.setText(R.string.clone_studio_restore_running);
        AppExecutors.io().execute(() -> {
            try {
                project.restore(snap);
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    setEnabled(true);
                    lastWorkingStamp = project.workingApk.lastModified();
                    packageInput.setText(project.getTargetPackage());
                    labelInput.setText(project.getAppLabel());
                    status.setText(R.string.clone_studio_restore_done);
                    refreshHistory();
                    refreshAsync();
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    setEnabled(true);
                    status.setText(getString(R.string.clone_studio_restore_failed) + "\n" + e.getMessage());
                });
            }
        });
    }

    private void confirmDeleteAllSnapshots() {
        if (project == null || busy) return;
        if (project.snapshots().isEmpty()) {
            status.setText(R.string.clone_studio_snapshots_empty);
            return;
        }
        new MaterialAlertDialogBuilder(this)
                .setTitle(R.string.clone_studio_delete_all_snapshots_title)
                .setMessage(R.string.clone_studio_delete_all_snapshots_message)
                .setPositiveButton(R.string.clone_studio_delete_all_snapshots,
                        (d, w) -> deleteAllSnapshots())
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void deleteAllSnapshots() {
        if (project == null || busy) return;
        busy = true;
        setEnabled(false);
        AppExecutors.io().execute(() -> {
            try {
                project.deleteAllSnapshots();
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    setEnabled(true);
                    status.setText(R.string.clone_studio_delete_all_snapshots_done);
                    refreshHistory();
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    setEnabled(true);
                    status.setText(getString(R.string.clone_studio_delete_all_snapshots_failed)
                            + "\n" + e.getMessage());
                });
            }
        });
    }

    private void undo() {
        if (project == null || busy) return;
        busy = true;
        AppExecutors.io().execute(() -> {
            try {
                boolean ok = project.undo();
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    status.setText(ok ? R.string.clone_studio_undo_done : R.string.clone_studio_no_snapshots);
                    if (ok) {
                        lastWorkingStamp = project.workingApk.lastModified();
                        refreshHistory();
                        refreshAsync();
                    }
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    status.setText(getString(R.string.clone_studio_undo_failed) + "\n" + e.getMessage());
                });
            }
        });
    }

    private void compare() {
        if (project == null) return;
        try {
            new CompareZipDialog(this, project.originalApk, project.workingApk).show();
        } catch (Exception e) {
            status.setText(getString(R.string.clone_studio_compare_failed) + "\n" + e.getMessage());
        }
    }

    private void validate() {
        if (project == null) return;
        final String target = target();
        List<CloneStudioEngine.Issue> issues = CloneStudioEngine.validate(this, project, target);
        StringBuilder sb = new StringBuilder();
        if (issues.isEmpty()) sb.append(getString(R.string.clone_studio_no_conflicts));
        for (CloneStudioEngine.Issue issue : issues) {
            String level;
            if (issue.severity == CloneStudioEngine.ERROR) level = getString(R.string.clone_studio_check_error);
            else if (issue.severity == CloneStudioEngine.WARNING) level = getString(R.string.clone_studio_check_warn);
            else level = getString(R.string.clone_studio_check_info);
            sb.append("\n\n[").append(level).append("] ").append(issueText(issue));
            if (issue.detail != null && !issue.detail.isEmpty()
                    && !issue.detail.equals(target)) {
                sb.append("\n").append(issue.detail);
            }
        }
        new MaterialAlertDialogBuilder(this)
                .setTitle(R.string.clone_studio_validate_title)
                .setMessage(sb.toString())
                .setPositiveButton(android.R.string.ok, null)
                .show();
    }

    private String issueText(CloneStudioEngine.Issue issue) {
        switch (issue.code) {
            case CloneStudioEngine.INVALID_PACKAGE: return getString(R.string.clone_studio_invalid_package);
            case CloneStudioEngine.SAME_AS_ORIGINAL: return getString(R.string.clone_studio_same_package);
            case CloneStudioEngine.INSTALLED: return getString(R.string.clone_studio_installed);
            case CloneStudioEngine.WORKING_MISSING: return getString(R.string.clone_studio_working_invalid);
            case CloneStudioEngine.WORKING_INVALID: return getString(R.string.clone_studio_working_invalid);
            case CloneStudioEngine.ORIGINAL_CHANGED: return getString(R.string.clone_studio_original_changed);
            case CloneStudioEngine.PACKAGE_PENDING: return getString(R.string.clone_studio_package_pending);
            case CloneStudioEngine.UNSIGNED: return getString(R.string.clone_studio_unsigned);
            case CloneStudioEngine.LABEL_EMPTY: return getString(R.string.clone_studio_label_empty);
            default: return issue.code;
        }
    }

    private void openIconEditor() {
        if (project == null || busy) return;
        snapshotBeforeEdit(getString(R.string.clone_studio_snapshot_before), () -> {
            Intent intent = new Intent(this, MainActivity.class)
                    .putExtra("openIconPath", project.workingApk.getAbsolutePath())
                    .putExtra("locatePath", project.workingApk.getAbsolutePath());
            startActivity(intent);
        });
    }

    private void openManifest() {
        if (project == null || busy) return;
        snapshotBeforeEdit(getString(R.string.clone_studio_snapshot_before), () -> {
            Intent intent = new Intent(this, MainActivity.class)
                    .putExtra("openManifestPath", project.workingApk.getAbsolutePath())
                    .putExtra("locatePath", project.workingApk.getAbsolutePath());
            startActivity(intent);
        });
    }

    private void openInternals() {
        if (project == null || busy) return;
        snapshotBeforeEdit(getString(R.string.clone_studio_snapshot_before), () -> {
            Intent intent = new Intent(this, MainActivity.class)
                    .putExtra("openArchivePath", project.workingApk.getAbsolutePath())
                    .putExtra("locatePath", project.workingApk.getAbsolutePath());
            startActivity(intent);
        });
    }

    private void openDex() {
        if (project == null) return;
        Intent intent = new Intent(this, DexBrowserActivity.class)
                .putExtra(DexBrowserActivity.EXTRA_APK, project.workingApk.getAbsolutePath());
        startActivity(intent);
    }

    private void openOverlayEditor() {
        if (project == null || busy) return;
        snapshotBeforeEdit(getString(R.string.clone_studio_snapshot_overlay), () -> {
            Intent intent = new Intent(this, MainActivity.class)
                    .putExtra("openOverlayPath", project.workingApk.getAbsolutePath())
                    .putExtra("locatePath", project.workingApk.getAbsolutePath());
            startActivity(intent);
        });
    }

    private void snapshotBeforeEdit(String label, Runnable after) {
        if (project == null) return;
        busy = true;
        AppExecutors.io().execute(() -> {
            try {
                project.snapshot(label);
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    refreshHistory();
                    if (after != null) after.run();
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    status.setText(getString(R.string.clone_studio_snapshot_failed) + "\n" + e.getMessage());
                });
            }
        });
    }

    private void openResources() {
        if (project == null || busy) return;
        busy = true;
        status.setText(R.string.clone_studio_analyzing);
        AppExecutors.io().execute(() -> {
            try {
                File arsc = new File(project.cacheDir, "resources.arsc");
                CloneStudioEngine.extractEntry(project.workingApk, "resources.arsc", arsc);
                project.snapshot(getString(R.string.clone_studio_snapshot_before));
                pendingArscEntry = "resources.arsc";
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    Intent intent = new Intent(this, ArscEditorActivity.class)
                            .putExtra("path", arsc.getAbsolutePath())
                            .putExtra("apkPath", project.workingApk.getAbsolutePath())
                            .putExtra("zipEntryPath", pendingArscEntry);
                    startActivityForResult(intent, REQ_ARSC);
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    status.setText(getString(R.string.clone_studio_open_failed) + "\n" + e.getMessage());
                });
            }
        });
    }

    private void chooseXml() {
        if (project == null || busy) return;
        busy = true;
        status.setText(R.string.clone_studio_analyzing);
        AppExecutors.io().execute(() -> {
            try {
                List<String> entries = CloneStudioEngine.listXmlEntries(project.workingApk);
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    if (entries.isEmpty()) {
                        status.setText(R.string.clone_studio_xml_empty);
                        return;
                    }
                    String[] items = entries.toArray(new String[0]);
                    new MaterialAlertDialogBuilder(this)
                            .setTitle(R.string.clone_studio_xml_title)
                            .setItems(items, (d, which) -> openXmlEntry(entries.get(which)))
                            .setNegativeButton(android.R.string.cancel, null)
                            .show();
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    status.setText(getString(R.string.clone_studio_open_failed) + "\n" + e.getMessage());
                });
            }
        });
    }

    private void scanUi() {
        if (project == null || busy) return;
        busy = true;
        status.setText(R.string.clone_studio_scanning);
        AppExecutors.io().execute(() -> {
            try {
                List<CloneUiScanner.LayoutSummary> summaries = CloneUiScanner.scan(project.workingApk);
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    if (summaries.isEmpty()) {
                        status.setText(R.string.clone_studio_scan_empty);
                        return;
                    }
                    String[] items = new String[summaries.size()];
                    for (int i = 0; i < summaries.size(); i++) {
                        CloneUiScanner.LayoutSummary s = summaries.get(i);
                        items[i] = getString(R.string.clone_studio_scan_summary, s.entry,
                                s.buttons, s.texts, s.menuItems, s.clickHandlers);
                    }
                    new MaterialAlertDialogBuilder(this)
                            .setTitle(R.string.clone_studio_scan_title)
                            .setItems(items, (d, which) -> showElements(summaries.get(which)))
                            .setNegativeButton(android.R.string.cancel, null)
                            .show();
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    status.setText(getString(R.string.clone_studio_open_failed) + "\n" + e.getMessage());
                });
            }
        });
    }

    private void showElements(CloneUiScanner.LayoutSummary summary) {
        if (summary.elements.isEmpty()) {
            openXmlEntry(summary.entry);
            return;
        }
        String[] items = new String[summary.elements.size()];
        for (int i = 0; i < summary.elements.size(); i++) {
            CloneUiScanner.Element e = summary.elements.get(i);
            StringBuilder sb = new StringBuilder(e.tag);
            if (e.id != null) sb.append(" · ").append(e.id);
            if (e.text != null) sb.append("\n").append(e.text);
            if (e.onClick != null) sb.append(" · onClick=").append(e.onClick);
            items[i] = sb.toString();
        }
        new MaterialAlertDialogBuilder(this)
                .setTitle(getString(R.string.clone_studio_elements_title, summary.entry))
                .setItems(items, (d, which) -> openXmlEntry(summary.entry))
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void openXmlEntry(String entry) {
        if (project == null) return;
        busy = true;
        AppExecutors.io().execute(() -> {
            try {
                File out = new File(project.cacheDir, "xml-" + Math.abs(entry.hashCode()) + ".xml");
                CloneStudioEngine.extractEntry(project.workingApk, entry, out);
                project.snapshot(getString(R.string.clone_studio_snapshot_before));
                pendingXmlEntry = entry;
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    Intent intent = new Intent(this, TextEditorActivity.class)
                            .putExtra("path", out.getAbsolutePath())
                            .putExtra("zf", project.workingApk.getAbsolutePath())
                            .putExtra("zipEntryPath", entry)
                            .putExtra("rootOriginalPath", project.workingApk.getAbsolutePath());
                    startActivityForResult(intent, REQ_XML);
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    status.setText(getString(R.string.clone_studio_open_failed) + "\n" + e.getMessage());
                });
            }
        });
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_IMPORT) {
            if (resultCode == RESULT_OK && data != null && data.getData() != null) {
                importBackup(data.getData());
            } else {
                status.setText(R.string.clone_studio_import_canceled);
            }
            return;
        }
        if (requestCode != REQ_ARSC && requestCode != REQ_XML) return;
        if (resultCode != 757 || data == null || data.getData() == null) {
            status.setText(R.string.clone_studio_no_result);
            return;
        }
        final String entry = requestCode == REQ_ARSC ? pendingArscEntry : pendingXmlEntry;
        if (entry == null || project == null) return;
        Uri uri = data.getData();
        final File edited = new File(uri.getPath());
        busy = true;
        status.setText(R.string.clone_studio_analyzing);
        AppExecutors.io().execute(() -> {
            File temp = new File(project.cacheDir, "replace-" + System.currentTimeMillis() + ".apk");
            try {
                CloneStudioEngine.replaceEntry(project.workingApk, entry, edited, temp);
                CloneProject.copy(temp, project.workingApk);
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    lastWorkingStamp = project.workingApk.lastModified();
                    status.setText(requestCode == REQ_ARSC
                            ? R.string.clone_studio_arsc_done : R.string.clone_studio_xml_done);
                    refreshHistory();
                    refreshAsync();
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    status.setText(getString(R.string.clone_studio_replace_failed) + "\n" + e.getMessage());
                });
            } finally {
                if (temp.isFile()) temp.delete();
            }
        });
    }

    private void renameProject() {
        if (project == null || busy) return;
        View content = getLayoutInflater().inflate(R.layout.dialog_rename_project, null);
        TextInputEditText input = content.findViewById(R.id.rename_input);
        input.setText(project.getName());
        input.setSelection(input.length());
        new MaterialAlertDialogBuilder(this)
                .setTitle(R.string.clone_studio_rename_title)
                .setView(content)
                .setPositiveButton(R.string.clone_studio_rename, (d, w) -> {
                    String name = input.getText() == null ? "" : input.getText().toString().trim();
                    if (name.isEmpty()) {
                        status.setText(R.string.clone_studio_rename_empty);
                        return;
                    }
                    busy = true;
                    setEnabled(false);
                    AppExecutors.io().execute(() -> {
                        try {
                            project.rename(name);
                            AppExecutors.runOnUiIfAlive(this, () -> {
                                busy = false;
                                setEnabled(true);
                                appName.setText(project.getName());
                                status.setText(R.string.clone_studio_rename_done);
                                refreshHistory();
                            });
                        } catch (Exception e) {
                            AppExecutors.runOnUiIfAlive(this, () -> {
                                busy = false;
                                setEnabled(true);
                                status.setText(getString(R.string.clone_studio_rename_failed) + "\n" + e.getMessage());
                            });
                        }
                    });
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void duplicateProject() {
        if (project == null || busy) return;
        busy = true;
        setEnabled(false);
        status.setText(R.string.clone_studio_duplicate_running);
        AppExecutors.io().execute(() -> {
            try {
                CloneProject copy = project.duplicate(this,
                        getString(R.string.clone_studio_copy_name, project.getName()));
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    status.setText(R.string.clone_studio_duplicate_done);
                    openProject(copy);
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    setEnabled(true);
                    status.setText(getString(R.string.clone_studio_duplicate_failed) + "\n" + e.getMessage());
                });
            }
        });
    }

    private void exportBackup() {
        if (project == null || busy) return;
        busy = true;
        setEnabled(false);
        status.setText(R.string.clone_studio_backup_running);
        AppExecutors.io().execute(() -> {
            try {
                File out = new File(project.cacheDir, "backup-" + System.currentTimeMillis() + ".zip");
                project.exportZip(out);
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    setEnabled(true);
                    status.setText(getString(R.string.clone_studio_backup_ready, out.getAbsolutePath()));
                    share(out, "application/zip");
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    setEnabled(true);
                    status.setText(getString(R.string.clone_studio_backup_failed) + "\n" + e.getMessage());
                });
            }
        });
    }

    private void importProject() {
        if (busy) return;
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT)
                .addCategory(Intent.CATEGORY_OPENABLE)
                .setType("*/*")
                .putExtra(Intent.EXTRA_MIME_TYPES, new String[]{
                        "application/zip", "application/x-zip-compressed", "application/octet-stream"});
        startActivityForResult(intent, REQ_IMPORT);
    }

    private void importBackup(Uri uri) {
        busy = true;
        setEnabled(false);
        status.setText(R.string.clone_studio_import_running);
        AppExecutors.io().execute(() -> {
            try (java.io.InputStream in = getContentResolver().openInputStream(uri)) {
                if (in == null) throw new java.io.IOException("Cannot open backup");
                CloneProject p = CloneProject.importZip(this, in);
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    setEnabled(true);
                    status.setText(R.string.clone_studio_import_done);
                    openProject(p);
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    busy = false;
                    setEnabled(true);
                    status.setText(getString(R.string.clone_studio_import_failed) + "\n" + e.getMessage());
                });
            }
        });
    }

    private void openProjects() {
        if (busy) return;
        busy = true;
        status.setText(R.string.clone_studio_loading);
        AppExecutors.io().execute(() -> {
            List<CloneProject> projects = CloneProject.list(this);
            long total = 0;
            for (CloneProject p : projects) total += p.totalSize();
            final long totalSize = total;
            AppExecutors.runOnUiIfAlive(this, () -> {
                busy = false;
                if (projects.isEmpty()) {
                    status.setText(R.string.clone_studio_projects_empty);
                    return;
                }
                String[] labels = new String[projects.size()];
                for (int i = 0; i < projects.size(); i++) {
                    CloneProject p = projects.get(i);
                    labels[i] = getString(R.string.clone_studio_project_item, p.getName(),
                            p.getTargetPackage(), CloneStudioEngine.formatSize(p.totalSize()));
                }
                View content = getLayoutInflater().inflate(R.layout.dialog_projects, null);
                TextView summary = content.findViewById(R.id.projects_summary);
                TextInputEditText search = content.findViewById(R.id.projects_search);
                ListView list = content.findViewById(R.id.projects_list);
                TextView empty = content.findViewById(R.id.projects_empty);
                summary.setText(getString(R.string.clone_studio_projects_summary,
                        projects.size(), CloneStudioEngine.formatSize(totalSize)));
                List<CloneProject> filtered = new ArrayList<>();
                ArrayAdapter<String> adapter = new ArrayAdapter<>(this,
                        android.R.layout.simple_list_item_1, new ArrayList<>());
                list.setAdapter(adapter);
                Runnable applyFilter = () -> {
                    String query = search.getText() == null ? ""
                            : search.getText().toString().trim().toLowerCase(Locale.getDefault());
                    filtered.clear();
                    adapter.clear();
                    for (int i = 0; i < projects.size(); i++) {
                        if (query.isEmpty() || labels[i].toLowerCase(Locale.getDefault()).contains(query)) {
                            filtered.add(projects.get(i));
                            adapter.add(labels[i]);
                        }
                    }
                    adapter.notifyDataSetChanged();
                    empty.setVisibility(filtered.isEmpty() ? View.VISIBLE : View.GONE);
                    list.setVisibility(filtered.isEmpty() ? View.GONE : View.VISIBLE);
                };
                search.addTextChangedListener(new TextWatcher() {
                    @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
                    @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
                    @Override public void afterTextChanged(Editable s) { applyFilter.run(); }
                });
                applyFilter.run();
                AlertDialog dialog = new MaterialAlertDialogBuilder(this)
                        .setTitle(R.string.clone_studio_projects_title)
                        .setView(content)
                        .setNegativeButton(android.R.string.cancel, null)
                        .create();
                list.setOnItemClickListener((parent, view, position, id) -> {
                    if (position < 0 || position >= filtered.size()) return;
                    CloneProject selected = filtered.get(position);
                    dialog.dismiss();
                    openProject(selected);
                });
                dialog.show();
            });
        });
    }

    private void exportWorking() {
        if (project == null || busy) return;
        share(project.workingApk);
        status.setText(R.string.clone_studio_export_ready);
    }

    private void deleteProject() {
        if (project == null || busy) return;
        String name = project.getName();
        new MaterialAlertDialogBuilder(this)
                .setTitle(R.string.clone_studio_delete_title)
                .setMessage(getString(R.string.clone_studio_delete_message, name))
                .setPositiveButton(R.string.clone_studio_delete, (d, w) -> {
                    busy = true;
                    setEnabled(false);
                    AppExecutors.io().execute(() -> {
                        project.delete();
                        AppExecutors.runOnUiIfAlive(this, () -> {
                            busy = false;
                            status.setText(R.string.clone_studio_delete_done);
                            finish();
                        });
                    });
                })
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void confirmBuild() {
        if (project == null || busy) return;
        List<CloneStudioEngine.Issue> issues = CloneStudioEngine.validate(this, project, target());
        if (CloneStudioEngine.hasErrors(issues)) {
            validate();
            return;
        }
        new MaterialAlertDialogBuilder(this)
                .setTitle(R.string.clone_studio_build)
                .setMessage(R.string.clone_studio_build_confirm)
                .setPositiveButton(R.string.clone_studio_build, (d, w) -> requestSigning())
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void requestSigning() {
        SignWrapper.requireAuth(this, this::build, () -> status.setText(R.string.clone_studio_build_no_key));
    }

    private void build(SignWrapper signer) {
        if (project == null || busy) return;
        final String target = target();
        final String label = label();
        busy = true;
        setEnabled(false);
        status.setText(R.string.clone_studio_build_running);
        ProgressManager progress = new ProgressManager(this, true).show();
        progress.setText(getString(R.string.clone_studio_build_running));
        final String old = project.getCurrentPackage();
        AppExecutors.io().execute(() -> {
            File unsigned = new File(project.cacheDir, "build-" + System.currentTimeMillis() + ".apk");
            try {
                project.snapshot(getString(R.string.clone_studio_snapshot_build));
                CloneStudioEngine.applyIdentity(this, project.workingApk, old, target, label, unsigned);
                String base = safeName(project.getAppName() == null ? "clone" : project.getAppName());
                File output = FileUtils.getUnusedFile(new File(project.buildDir, base + "-signed.apk"));
                signer.signApk(unsigned, output);
                AppExecutors.runOnUiIfAlive(this, () -> {
                    progress.dismiss();
                    busy = false;
                    setEnabled(true);
                    lastWorkingStamp = project.workingApk.lastModified();
                    status.setText(getString(R.string.clone_studio_build_done) + "\n"
                            + getString(R.string.clone_studio_output, output.getAbsolutePath())
                            + "\n" + getString(R.string.clone_studio_size,
                            CloneStudioEngine.formatSize(output.length())));
                    refreshHistory();
                    showBuildSuccess(output);
                });
            } catch (Exception e) {
                AppExecutors.runOnUiIfAlive(this, () -> {
                    progress.dismiss();
                    busy = false;
                    setEnabled(true);
                    status.setText(getString(R.string.clone_studio_build_failed) + "\n" + e.getMessage());
                });
            } finally {
                if (unsigned.isFile()) unsigned.delete();
            }
        });
    }

    private void showBuildSuccess(File output) {
        new MaterialAlertDialogBuilder(this)
                .setTitle(R.string.clone_studio_build_done)
                .setMessage(output.getAbsolutePath())
                .setPositiveButton(R.string.clone_studio_install, (d, w) -> InstallUtil.installApkWithDialog(this, output))
                .setNeutralButton(R.string.clone_studio_share, (d, w) -> share(output))
                .setNegativeButton(android.R.string.cancel, null)
                .show();
    }

    private void share(File file) {
        share(file, "application/vnd.android.package-archive");
    }

    private void share(File file, String mime) {
        try {
            Uri uri = FileProvider.getUriForFile(this, getPackageName() + ".provider", file);
            Intent send = new Intent(Intent.ACTION_SEND)
                    .setType(mime)
                    .putExtra(Intent.EXTRA_STREAM, uri)
                    .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
            startActivity(Intent.createChooser(send, getString(R.string.clone_studio_share)));
        } catch (Exception e) {
            status.setText(e.getMessage());
        }
    }

    private static String safeName(String name) {
        String value = name == null ? "clone" : name.trim();
        value = value.replaceAll("[^A-Za-z0-9._-]+", "_");
        if (value.isEmpty()) value = "clone";
        return value;
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (project == null || busy) return;
        AppExecutors.io().execute(() -> {
            try {
                File overlay = newestOverlay();
                if (overlay != null) {
                    project.adopt(overlay, getString(R.string.clone_studio_snapshot_overlay));
                    overlay.delete();
                    AppExecutors.runOnUiIfAlive(this, () -> {
                        lastWorkingStamp = project.workingApk.lastModified();
                        status.setText(R.string.clone_studio_overlay_done);
                        refreshHistory();
                        refreshAsync();
                    });
                    return;
                }
                long stamp = project.workingApk.lastModified();
                if (stamp != lastWorkingStamp) {
                    AppExecutors.runOnUiIfAlive(this, () -> {
                        lastWorkingStamp = project.workingApk.lastModified();
                        refreshHistory();
                        refreshAsync();
                    });
                }
            } catch (Exception ignored) {}
        });
    }

    private File newestOverlay() {
        File dir = project.directory;
        File[] files = dir.listFiles();
        if (files == null) return null;
        File best = null;
        for (File f : files) {
            String n = f.getName();
            if (f.isFile() && n.startsWith("working_overlay") && n.endsWith(".apk")
                    && (best == null || f.lastModified() > best.lastModified())) {
                best = f;
            }
        }
        return best;
    }
}
