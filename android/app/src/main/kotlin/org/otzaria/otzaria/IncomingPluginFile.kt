package org.otzaria.otzaria

import java.io.File
import java.io.InputStream
import java.net.URLEncoder

// קובץ `.otzplugin` שנפתח מאפליקציה אחרת ("פתח באמצעות", issue #8231).
//
// אנדרואיד מוסר `content://` בלי נתיב, ולכן מעתיקים את הקובץ למטמון שלנו
// ומעבירים את הנתיב ל-Dart בקישור `otzaria://plugin/install-local`, כמו
// בשאר מערכות ההפעלה. בלי קריאות אנדרואיד, כדי שיהיה אפשר לבדוק ב-JVM.
internal object IncomingPluginFile {
    private const val EXTENSION = ".otzplugin"
    private const val DIRECTORY = "opened_plugins"
    private const val MAX_AGE_MILLIS = 24L * 60 * 60 * 1000

    // שם הקובץ לשמירה, או `null` כשאינו קובץ תוסף. שם התצוגה מגיע
    // מאפליקציה אחרת: לוקחים רק את הרכיב האחרון ובלי תווי בקרה.
    fun fileName(displayName: String?): String? {
        val name = displayName?.substringAfterLast('/')?.substringAfterLast('\\')?.trim()
            ?: return null
        if (name.any { it.code < 32 } || name.length <= EXTENSION.length) return null
        return name.takeIf { it.endsWith(EXTENSION, ignoreCase = true) }
    }

    // מעתיק לתיקייה חדשה, כדי שפתיחה נוספת לא תדרוס קובץ שעדיין מותקן.
    // תיקיות ישנות מיממה נמחקות.
    fun copy(input: InputStream, cacheDir: File, name: String, now: Long): File {
        val root = File(cacheDir, DIRECTORY)
        root.listFiles()?.filter { now - it.lastModified() > MAX_AGE_MILLIS }
            ?.forEach { it.deleteRecursively() }
        var dir = File(root, now.toString())
        var attempt = 0
        while (dir.exists()) dir = File(root, "$now-${++attempt}")
        dir.mkdirs()
        val target = File(dir, name)
        input.use { source -> target.outputStream().use { source.copyTo(it) } }
        return target
    }

    // הקישור שה-Dart מנתב ל-`InstallLocalPluginAction`.
    fun installUri(path: String): String =
        "otzaria://plugin/install-local?path=" + URLEncoder.encode(path, "UTF-8")
}
