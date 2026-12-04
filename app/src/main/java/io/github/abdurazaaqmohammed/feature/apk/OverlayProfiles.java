package io.github.abdurazaaqmohammed.feature.apk;

import io.github.abdurazaaqmohammed.feature.apk.OverlayInjectorUtil;


import android.content.Context;
import android.content.SharedPreferences;

import androidx.preference.PreferenceManager;

import com.google.gson.Gson;
import com.google.gson.JsonObject;
import com.google.gson.JsonParser;
import com.google.gson.reflect.TypeToken;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Pattern;

public final class OverlayProfiles {

    private static final Gson GSON = new Gson();
    private static final Pattern BASE64_PATTERN = Pattern.compile("[A-Za-z0-9+/]*={0,2}");
    private static final int MAX_PROFILE_JSON_CHARS = 1_000_000;

    static final class DialogProfileDocument {
        final String name;
        final OverlayInjectorUtil.DialogOptions options;

        DialogProfileDocument(String name, OverlayInjectorUtil.DialogOptions options) {
            this.name = name;
            this.options = options;
        }
    }

    private OverlayProfiles() {
    }

    public static List<String> toastNames(Context context) {
        return new ArrayList<>(loadMap(context, "overlay_toast_profiles").keySet());
    }

    public static List<String> dialogNames(Context context) {
        return new ArrayList<>(loadMap(context, "overlay_dialog_profiles").keySet());
    }

    public static OverlayInjectorUtil.ToastOptions getToast(Context context, String name) {
        try {
            String json = loadMap(context, "overlay_toast_profiles").get(name);
            if (json == null) return null;
            return GSON.fromJson(json, OverlayInjectorUtil.ToastOptions.class);
        } catch (Exception e) {
            return null;
        }
    }

    public static OverlayInjectorUtil.DialogOptions getDialog(Context context, String name) {
        try {
            String json = loadMap(context, "overlay_dialog_profiles").get(name);
            if (json == null) return null;
            return GSON.fromJson(json, OverlayInjectorUtil.DialogOptions.class);
        } catch (Exception e) {
            return null;
        }
    }

    public static void putToast(Context context, String name, OverlayInjectorUtil.ToastOptions opts) {
        Map<String, String> map = loadMap(context, "overlay_toast_profiles");
        map.put(name, GSON.toJson(opts));
        saveMap(context, "overlay_toast_profiles", map);
    }

    public static void putDialog(Context context, String name, OverlayInjectorUtil.DialogOptions opts) {
        Map<String, String> map = loadMap(context, "overlay_dialog_profiles");
        map.put(name, GSON.toJson(opts));
        saveMap(context, "overlay_dialog_profiles", map);
    }

    public static void removeToast(Context context, String name) {
        Map<String, String> map = loadMap(context, "overlay_toast_profiles");
        map.remove(name);
        saveMap(context, "overlay_toast_profiles", map);
    }

    public static void removeDialog(Context context, String name) {
        Map<String, String> map = loadMap(context, "overlay_dialog_profiles");
        map.remove(name);
        saveMap(context, "overlay_dialog_profiles", map);
    }

    static String exportDialogProfile(String name, OverlayInjectorUtil.DialogOptions options) {
        String normalizedName = name == null ? "" : name.trim();
        if (normalizedName.isEmpty() || normalizedName.length() > 80 || options == null) {
            throw new IllegalArgumentException("Dialog profile name and settings are required");
        }
        validateDialogOptions(options);
        JsonObject document = new JsonObject();
        document.addProperty("format", "mpmanager-dialog-profile");
        document.addProperty("version", 1);
        document.addProperty("name", normalizedName);
        document.add("dialog", GSON.toJsonTree(options));
        String json = GSON.toJson(document);
        if (json.length() > MAX_PROFILE_JSON_CHARS) {
            throw new IllegalArgumentException("Dialog profile exceeds the 1 MB export limit");
        }
        return json;
    }

    static DialogProfileDocument importDialogProfile(String json) {
        if (json == null || json.trim().isEmpty() || json.length() > MAX_PROFILE_JSON_CHARS) {
            throw new IllegalArgumentException("Invalid dialog profile size");
        }
        try {
            JsonObject document = JsonParser.parseString(json).getAsJsonObject();
            if (!"mpmanager-dialog-profile".equals(document.get("format").getAsString())
                    || document.get("version").getAsInt() != 1
                    || !document.has("dialog") || !document.get("dialog").isJsonObject()) {
                throw new IllegalArgumentException("Unsupported dialog profile format or version");
            }
            String name = document.get("name").getAsString().trim();
            if (name.isEmpty() || name.length() > 80) {
                throw new IllegalArgumentException("Invalid dialog profile name");
            }
            OverlayInjectorUtil.DialogOptions options =
                    GSON.fromJson(document.getAsJsonObject("dialog"), OverlayInjectorUtil.DialogOptions.class);
            validateDialogOptions(options);
            return new DialogProfileDocument(name, options);
        } catch (IllegalArgumentException e) {
            throw e;
        } catch (RuntimeException e) {
            throw new IllegalArgumentException("Malformed dialog profile", e);
        }
    }

    private static void validateDialogOptions(OverlayInjectorUtil.DialogOptions options) {
        if (options == null) throw new IllegalArgumentException("Missing dialog settings");
        if (!isBounded(options.title, 500) || !isBounded(options.message, 10_000)
                || !isBounded(options.positive, 200) || !isBounded(options.negative, 200)
                || !isBounded(options.neutral, 200)) {
            throw new IllegalArgumentException("Dialog text exceeds the supported limits");
        }
        if (!isOneOf(options.stylePreset, "android", "ios_inspired", "material", "minimal", "rounded", "custom")
                || !isOneOf(options.hookMethod, "onCreate", "onResume")
                || !isFiniteInRange(options.cornerRadiusDp, 0f, 256f)
                || !isFiniteInRange(options.borderWidthDp, 0f, 64f)
                || options.countdownSeconds < 0 || options.countdownSeconds > 300
                || options.animSpeedMs < 0 || options.animSpeedMs > 60_000) {
            throw new IllegalArgumentException("Dialog settings contain unsupported values");
        }
        if (options.imageBase64 != null && options.imageBase64.length() > 8_000_000
                || options.widgets != null && options.widgets.size() > 100) {
            throw new IllegalArgumentException("Dialog media or widget count exceeds the supported limits");
        }
        validateActionTarget(options.positiveUrl);
        validateActionTarget(options.negativeUrl);
        validateActionTarget(options.neutralUrl);
        if (options.widgets == null) return;
        for (OverlayInjectorUtil.AdvWidget widget : options.widgets) {
            if (widget == null || !isOneOf(widget.kind, "text", "image", "button")
                    || !isBounded(widget.text, 10_000)
                    || !isFiniteInRange(widget.textSizeSp, 0f, 100f)
                    || widget.leftDp < -10_000 || widget.leftDp > 10_000
                    || widget.topDp < -10_000 || widget.topDp > 10_000
                    || widget.imageB64 != null && widget.imageB64.length() > 8_000_000) {
                throw new IllegalArgumentException("Dialog widget contains unsupported values");
            }
            if ("button".equals(widget.kind)) validateActionTarget(widget.url);
        }
    }

    private static void validateActionTarget(String target) {
        if (target == null || target.isEmpty()) return;
        String action = OverlayInjectorUtil.actionForTarget(target);
        if ("copy_text".equals(action) || "share_text".equals(action)) {
            int colon = target.indexOf(':');
            String payload = colon < 0 ? "" : target.substring(colon + 1);
            if (payload.isEmpty() || payload.length() > 2668 || payload.length() % 4 != 0
                    || !BASE64_PATTERN.matcher(payload).matches()) {
                throw new IllegalArgumentException("Invalid internal text action");
            }
            return;
        }
        try {
            OverlayInjectorUtil.normalizeActionTarget(action, target);
        } catch (IllegalArgumentException e) {
            throw new IllegalArgumentException("Invalid dialog button target", e);
        }
    }

    private static boolean isBounded(String value, int maxLength) {
        return value == null || value.length() <= maxLength;
    }

    private static boolean isFiniteInRange(float value, float min, float max) {
        return Float.isFinite(value) && value >= min && value <= max;
    }

    private static boolean isOneOf(String value, String... allowed) {
        if (value == null) return false;
        for (String item : allowed) {
            if (item.equalsIgnoreCase(value)) return true;
        }
        return false;
    }

    private static Map<String, String> loadMap(Context context, String key) {
        try {
            SharedPreferences prefs = PreferenceManager.getDefaultSharedPreferences(context);
            String json = prefs.getString(key, "");
            if (json == null || json.isEmpty()) return new LinkedHashMap<>();
            Map<String, String> map = GSON.fromJson(json,
                    new TypeToken<LinkedHashMap<String, String>>() {
                    }.getType());
            return map == null ? new LinkedHashMap<>() : map;
        } catch (Exception e) {
            return new LinkedHashMap<>();
        }
    }

    private static void saveMap(Context context, String key, Map<String, String> map) {
        try {
            PreferenceManager.getDefaultSharedPreferences(context).edit()
                    .putString(key, GSON.toJson(map)).apply();
        } catch (Exception ignored) {
        }
    }
}
