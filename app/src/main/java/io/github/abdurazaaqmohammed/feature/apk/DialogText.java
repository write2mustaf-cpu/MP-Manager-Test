package io.github.abdurazaaqmohammed.feature.apk;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Build;

import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/** Arabic labels for the dialog studio; unknown labels fall back to English. */
final class DialogText {

    private static final Map<String, String> AR = new HashMap<>();

    static {
        AR.put("Dialog studio", "استوديو الحوار");
        AR.put("Workflows", "سير العمل");
        AR.put("Appearance", "المظهر");
        AR.put("Preview", "معاينة");
        AR.put("No workflows yet", "لا توجد سير عمل بعد");
        AR.put("Workflows run on tap; Appearance controls size, color and position; Preview shows the result.",
                "سير العمل ينفّذ خطوات عند الضغط، والمظهر يضبط الحجم واللون والموضع، والمعاينة تعرض النتيجة.");
        AR.put("Dialog appearance", "مظهر مربع الحوار");
        AR.put("Content", "المحتوى");
        AR.put("Content (configured)", "المحتوى (مُعد)");
        AR.put("Sizes are in sp. Width and height are in dp; leave empty to wrap content. Tap a section to expand or collapse it.",
                "الأحجام بالـsp، والعرض والارتفاع بالـdp؛ اتركه فارغاً ليلتف المحتوى. اضغط قسماً لطيّه أو فتحه.");
        AR.put("Text", "النص");
        AR.put("Title size", "حجم العنوان");
        AR.put("Message size", "حجم الرسالة");
        AR.put("Button size", "حجم الأزرار");
        AR.put("Dim 0..1", "التعتيم 0..1");
        AR.put("Title gravity", "محاذاة العنوان");
        AR.put("Message gravity", "محاذاة الرسالة");
        AR.put("Bold title", "عنوان عريض");
        AR.put("Bold message", "رسالة عريضة");
        AR.put("Button text all caps", "أحرف الأزرار كبيرة");
        AR.put("Window", "النافذة");
        AR.put("Dialog position", "موضع الحوار");
        AR.put("Width (dp)", "العرض (dp)");
        AR.put("Height (dp)", "الارتفاع (dp)");
        AR.put("Icon", "الأيقونة");
        AR.put("Icon base64 PNG", "أيقونة base64 PNG");
        AR.put("Use dialog image", "استخدام صورة الحوار");
        AR.put("Clear icon", "مسح الأيقونة");
        AR.put("Reset", "إعادة ضبط");
        AR.put("Save", "حفظ");
        AR.put("Cancel", "إلغاء");
        AR.put("Close", "إغلاق");
        AR.put("OK", "موافق");
        AR.put("Preview title", "عنوان المعاينة");
        AR.put("Preview message. Check the title, message, buttons, dim, position and icon.",
                "رسالة المعاينة. تحقق من العنوان والرسالة والأزرار والتعتيم والموضع والأيقونة.");


        AR.put("Dialog content", "محتوى الحوار");
        AR.put("Add page", "إضافة صفحة");
        AR.put("Components", "المكوّنات");
        AR.put("JSON", "JSON");
        AR.put("Title", "العنوان");
        AR.put("Page id", "معرّف الصفحة");
        AR.put("Visible if (expression)", "ظاهر إذا (تعبير)");
        AR.put("Empty text", "نص فارغ");
        AR.put("Raw page JSON (optional)", "JSON الصفحة الخام (اختياري)");
        AR.put("Element id", "معرّف العنصر");
        AR.put("Label", "التسمية");
        AR.put("Hint / helper", "تلميح / مساعد");
        AR.put("Helper text", "نص مساعد");
        AR.put("Value", "القيمة");
        AR.put("Default", "الافتراضي");
        AR.put("Enabled if (expression)", "مفعّل إذا (تعبير)");
        AR.put("Required", "إلزامي");
        AR.put("Min selections", "الحد الأدنى للاختيارات");
        AR.put("Max selections", "الحد الأقصى للاختيارات");
        AR.put("Too few selections", "اختيارات قليلة جداً");
        AR.put("Too many selections", "اختيارات كثيرة جداً");
        AR.put("Select all buttons", "أزرار تحديد الكل");
        AR.put("Select all", "تحديد الكل");
        AR.put("Clear all", "مسح الكل");
        AR.put("Reset all fields", "إعادة تعيين كل الحقول");
        AR.put("Character counter", "عداد الأحرف");
        AR.put("Format template (e.g. {name})", "قالب التنسيق (مثال {name})");
        AR.put("Reset button", "زر إعادة التعيين");
        AR.put("Copy button", "زر النسخ");
        AR.put("Reset", "إعادة تعيين");
        AR.put("Copy", "نسخ");
        AR.put("Copied", "تم النسخ");
        AR.put("Hide labels", "إخفاء التسميات");
        AR.put("Empty value text", "نص القيمة الفارغة");
        AR.put("Clearable", "قابل للمسح");
        AR.put("Clear", "مسح");
        AR.put("OK", "موافق");
        AR.put("Select...", "اختر...");
        AR.put("Only visible fields", "الحقول الظاهرة فقط");
        AR.put("Prefix", "بادئة");
        AR.put("Suffix", "لاحقة");
        AR.put("Searchable", "قابل للبحث");
        AR.put("Min date (YYYY-MM-DD)", "أدنى تاريخ (YYYY-MM-DD)");
        AR.put("Max date (YYYY-MM-DD)", "أقصى تاريخ (YYYY-MM-DD)");
        AR.put("Min time (HH:MM)", "أدنى وقت (HH:MM)");
        AR.put("Max time (HH:MM)", "أقصى وقت (HH:MM)");
        AR.put("Summary", "ملخص");
        AR.put("Exclude field ids (comma separated)", "استبعاد معرفات الحقول (مفصولة بفواصل)");
        AR.put("Separator", "الفاصل");
        AR.put("Include empty values", "تضمين القيم الفارغة");
        AR.put("Search", "بحث");
        AR.put("Required if (expression)", "إلزامي إذا (تعبير)");
        AR.put("Text expression", "تعبير النص");
        AR.put("Rows expression", "تعبير الصفوف");
        AR.put("Show value", "إظهار القيمة");
        AR.put("Stroke width", "سماكة الحد");
        AR.put("Stroke color", "لون الحد");
        AR.put("Text color", "لون النص");
        AR.put("Back", "السابق");
        AR.put("Next", "التالي");
        AR.put("Page", "صفحة");
        AR.put("Navigation", "التنقل");
        AR.put("Read only", "للقراءة فقط");
        AR.put("Input type", "نوع الإدخال");
        AR.put("Options (comma separated)", "الخيارات (مفصولة بفواصل)");
        AR.put("Options from field id", "الخيارات من حقل");
        AR.put("Option map JSON", "خريطة الخيارات JSON");
        AR.put("Options expression", "تعبير الخيارات");
        AR.put("Compute expression", "تعبير الحساب");
        AR.put("Min", "الأدنى");
        AR.put("Max", "الأقصى");
        AR.put("Step", "الخطوة");
        AR.put("Min length", "أقل طول");
        AR.put("Max length", "أقصى طول");
        AR.put("Pattern", "النمط");
        AR.put("Validation message", "رسالة التحقق");
        AR.put("Valid if (expression)", "صالح إذا (تعبير)");
        AR.put("Lines", "الأسطر");
        AR.put("Mask (e.g. ###-##-####)", "القناع (مثال ###-##-####)");
        AR.put("Text size (sp)", "حجم النص (sp)");
        AR.put("Color", "اللون");
        AR.put("Align", "المحاذاة");
        AR.put("Bold", "عريض");
        AR.put("Italic", "مائل");
        AR.put("HTML", "HTML");
        AR.put("Image base64", "صورة base64");
        AR.put("Height (dp)", "الارتفاع (dp)");
        AR.put("Scale", "التحجيم");
        AR.put("Background color", "لون الخلفية");
        AR.put("Corner radius (dp)", "نصف القطر (dp)");
        AR.put("Padding (dp)", "الحشو (dp)");
        AR.put("Expanded", "مفتوح");
        AR.put("Child elements JSON", "JSON العناصر الفرعية");
        AR.put("Workflow JSON", "JSON سير العمل");
        AR.put("Expression", "التعبير");
        AR.put("Format (fixed2, percent)", "التنسيق (fixed2, percent)");
        AR.put("Value expression", "تعبير القيمة");
        AR.put("Indeterminate", "غير محدد");
        AR.put("Headers (comma separated)", "العناوين (مفصولة بفواصل)");
        AR.put("Rows JSON", "JSON الصفوف");
        AR.put("Tabs JSON", "JSON التبويبات");
        AR.put("Component", "المكوّن");
        AR.put("Component name", "اسم المكوّن");
        AR.put("Content JSON", "JSON المحتوى");
        AR.put("Copy", "نسخ");
        AR.put("Paste", "لصق");
        AR.put("Edit page", "تعديل الصفحة");
        AR.put("Add element", "إضافة عنصر");
        AR.put("Save as component", "حفظ كمكوّن");
        AR.put("Move up", "تحريك لأعلى");
        AR.put("Move down", "تحريك لأسفل");
        AR.put("Delete page", "حذف الصفحة");
        AR.put("Edit properties", "تعديل الخصائص");
        AR.put("Duplicate", "تكرار");
        AR.put("Duplicate page", "تكرار الصفحة");
        AR.put("Delete", "حذف");
        AR.put("Dialog preview", "معاينة الحوار");
        AR.put("No content elements", "لا توجد عناصر محتوى");
        AR.put("Build pages, fields, lists, images, tables, calculations and nested sections inside one dialog. Fields are saved as JSON and stay compatible with existing dialogs.",
                "أنشئ صفحات وحقولاً وقوائم وصوراً وجداول وحسابات وأقساماً متداخلة داخل حوار واحد. تُحفظ الحقول بصيغة JSON وتظل متوافقة مع الحوارات السابقة.");
        AR.put("Dialog workflows", "سير عمل الحوار");
        AR.put("One workflow per button and per event. Tap a card to edit its steps; use ⋮ for settings, simulation or clearing.",
                "سير عمل لكل زر ولكل حدث. اضغط بطاقة لتعديل خطواتها؛ استخدم ⋮ للإعدادات أو المحاكاة أو المسح.");
        AR.put("Variables", "المتغيرات");
        AR.put("Use ${name} inside text, URLs and messages.", "استخدم ${name} داخل النصوص والروابط والرسائل.");
        AR.put("Add variable", "إضافة متغير");
        AR.put("Positive button", "الزر الإيجابي");
        AR.put("Negative button", "الزر السلبي");
        AR.put("Neutral button", "الزر المحايد");
        AR.put("When dialog opens", "عند فتح الحوار");
        AR.put("When dialog is dismissed", "عند إغلاق الحوار");
        AR.put("Edit steps", "تعديل الخطوات");
        AR.put("Settings", "الإعدادات");
        AR.put("Copy from…", "نسخ من…");
        AR.put("Test", "اختبار");
        AR.put("Clear", "مسح");
        AR.put("Copy workflow from", "نسخ سير العمل من");
        AR.put("Add step", "إضافة خطوة");
        AR.put("No steps yet. Add one above.", "لا توجد خطوات بعد. أضف خطوة من الأعلى.");
        AR.put("Edit step", "تعديل الخطوة");
        AR.put("Edit", "تعديل");
        AR.put("Duplicate", "تكرار");
        AR.put("Duplicate page", "تكرار الصفحة");
        AR.put("Move up", "أعلى");
        AR.put("Move down", "أسفل");
        AR.put("Delete", "حذف");
        AR.put("Action", "الإجراء");
        AR.put("Step label (log)", "اسم الخطوة (السجل)");
        AR.put("Nested dialog title", "عنوان الحوار المتداخل");
        AR.put("Target / text", "الهدف / النص");
        AR.put("Variable name", "اسم المتغير");
        AR.put("Value / increment", "القيمة / الزيادة");
        AR.put("Button", "الزر");
        AR.put("Nested dialog button", "زر الحوار المتداخل");
        AR.put("Button state", "حالة الزر");
        AR.put("Condition", "الشرط");
        AR.put("Condition variable", "متغير الشرط");
        AR.put("Operator", "العامل");
        AR.put("Condition value", "قيمة الشرط");
        AR.put("Negate condition", "عكس الشرط");
        AR.put("Delay (ms)", "التأخير (ms)");
        AR.put("Retry count", "عدد المحاولات");
        AR.put("Retry delay (ms)", "تأخير المحاولة (ms)");
        AR.put("Max runs", "أقصى تشغيل");
        AR.put("Enabled", "مفعّل");
        AR.put("Stop workflow on error", "إيقاف سير العمل عند الخطأ");
        AR.put("Write step to log", "كتابة الخطوة في السجل");
        AR.put("Timing & limits", "التوقيت والحدود");
        AR.put("If branches", "فروع الشرط");
        AR.put("Used only when the action is 'if'.", "تُستخدم فقط عندما يكون الإجراء 'if'.");
        AR.put("Edit then", "تعديل then");
        AR.put("Edit else", "تعديل else");
        AR.put("Then steps", "خطوات then");
        AR.put("Else steps", "خطوات else");
        AR.put("Limits", "الحدود");
        AR.put("Max steps", "أقصى خطوات");
        AR.put("Timeout (ms)", "المهلة (ms)");
        AR.put("Cooldown (ms)", "التهدئة (ms)");
        AR.put("Debounce (ms)", "منع التكرار (ms)");
        AR.put("Initial delay (ms)", "التأخير الأولي (ms)");
        AR.put("Step delay (ms)", "تأخير الخطوة (ms)");
        AR.put("Behavior", "السلوك");
        AR.put("Workflow enabled", "سير العمل مفعّل");
        AR.put("Queue clicks instead of ignoring them", "صف النقرات بدل تجاهلها");
        AR.put("Dismiss dialog when workflow finishes", "إغلاق الحوار عند انتهاء سير العمل");
        AR.put("Stop on error", "الإيقاف عند الخطأ");
        AR.put("Write execution log", "كتابة سجل التنفيذ");
        AR.put("Reset variables on every run", "إعادة ضبط المتغيرات في كل تشغيل");
        AR.put("Run only once", "التشغيل مرة واحدة");
        AR.put("Dismiss on error", "الإغلاق عند الخطأ");
        AR.put("Dismiss on timeout", "الإغلاق عند المهلة");
        AR.put("Workflow settings", "إعدادات سير العمل");
        AR.put("Add steps first", "أضف خطوات أولاً");
        AR.put("Simulation only. Nothing was opened, dialed, copied or sent.",
                "محاكاة فقط. لم يتم فتح أو اتصال أو نسخ أو إرسال أي شيء.");
        AR.put("name", "الاسم");
        AR.put("value", "القيمة");
    }

    private DialogText() {
    }

    static String tr(Context context, String english) {
        if (english == null || english.isEmpty() || !isArabic(context)) return english;
        String arabic = AR.get(english);
        return arabic == null ? english : arabic;
    }


    static String workflowsSummary(Context context, int active, int total) {
        if (!isArabic(context)) {
            return active == 0 ? "No workflows yet" : active + " workflows, " + total + " steps";
        }
        return active == 0 ? "لا توجد سير عمل بعد" : active + " سير عمل، " + total + " خطوة";
    }

    static String workflowsButton(Context context, int steps) {
        if (!isArabic(context)) return steps == 0 ? "Workflows" : "Workflows (" + steps + " steps)";
        return steps == 0 ? "سير العمل" : "سير العمل (" + steps + " خطوة)";
    }

    static String appearanceButton(Context context, boolean custom) {
        if (!isArabic(context)) return custom ? "Appearance (custom)" : "Appearance";
        return custom ? "المظهر (مخصص)" : "المظهر";
    }

    static String contentButton(Context context, boolean custom) {
        if (!isArabic(context)) return custom ? "Content (configured)" : "Content";
        return custom ? "المحتوى (مُعد)" : "المحتوى";
    }

    static String[] labels(Context context, String[] values, String[] arabic) {
        return isArabic(context) ? arabic : values;
    }

    static String steps(Context context, int count) {
        return isArabic(context) ? count + " خطوة · اضغط للتعديل"
                : count + " steps · tap to edit";
    }

    static String stepsTitle(Context context, String slotTitle) {
        return tr(context, slotTitle) + (isArabic(context) ? " — الخطوات" : " steps");
    }

    static String simulation(Context context, String slotTitle) {
        return (isArabic(context) ? "محاكاة: " : "Simulation: ") + tr(context, slotTitle);
    }

    static boolean isArabic(Context context) {
        Configuration config = context.getResources().getConfiguration();
        Locale locale = Build.VERSION.SDK_INT >= 24
                ? config.getLocales().get(0) : config.locale;
        return locale != null && "ar".equals(locale.getLanguage());
    }
}
