package org.otzaria.otzaria

import android.content.ContentResolver
import android.content.Intent
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.provider.OpenableColumns
import android.util.Log
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

open class MainActivity : FlutterActivity() {
    private var externalActivationChannel: MethodChannel? = null
    private var folderImportChannel: FolderImportChannel? = null
    private var appExitInfoChannel: AppExitInfoChannel? = null
    private var hangMonitorChannel: HangMonitorChannel? = null
    private var foregroundWorkChannel: ForegroundWorkChannel? = null
    private var androidUpdateChannel: AndroidUpdateChannel? = null
    private var downloadNetworkChannel: DownloadNetworkChannel? = null
    private var pdfFileExportChannel: PdfFileExportChannel? = null
    private var pluginFileExportChannel: PluginFileExportChannel? = null
    private var dartActivationListenerReady = false
    private val pendingActivationUris = mutableListOf<String>()

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        externalActivationChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            EXTERNAL_ACTIVATION_CHANNEL,
        ).apply {
            setMethodCallHandler { call, result ->
                when (call.method) {
                    GET_PENDING_URI_STRINGS_METHOD -> {
                        dartActivationListenerReady = true
                        val pendingUris = pendingActivationUris.toList()
                        pendingActivationUris.clear()
                        result.success(pendingUris)
                    }

                    else -> result.notImplemented()
                }
            }
        }

        folderImportChannel = FolderImportChannel(this, flutterEngine.dartExecutor.binaryMessenger)
        appExitInfoChannel = AppExitInfoChannel(this, flutterEngine.dartExecutor.binaryMessenger)
        hangMonitorChannel = HangMonitorChannel(flutterEngine.dartExecutor.binaryMessenger)
        foregroundWorkChannel = ForegroundWorkChannel(this, flutterEngine.dartExecutor.binaryMessenger)
        androidUpdateChannel = AndroidUpdateChannel(this, flutterEngine.dartExecutor.binaryMessenger)

        downloadNetworkChannel = DownloadNetworkChannel(this, flutterEngine.dartExecutor.binaryMessenger)
        pdfFileExportChannel = PdfFileExportChannel(this, flutterEngine.dartExecutor.binaryMessenger)
        pluginFileExportChannel?.dispose()
        pluginFileExportChannel = PluginFileExportChannel(this, flutterEngine.dartExecutor.binaryMessenger)

        enqueueIntentUriIfNeeded(intent)
        importPluginFileIfNeeded(intent)
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        if (androidUpdateChannel?.onActivityResult(requestCode, resultCode, data) == true) return
        if (folderImportChannel?.onActivityResult(requestCode, resultCode, data) == true) return
        if (pdfFileExportChannel?.onActivityResult(requestCode, resultCode, data) == true) return
        if (pluginFileExportChannel?.onActivityResult(requestCode, resultCode, data) == true) return
        super.onActivityResult(requestCode, resultCode, data)
    }

    override fun onResume() {
        hangMonitorChannel?.onResume()
        super.onResume()
        androidUpdateChannel?.onResume()
    }

    override fun onPause() {
        hangMonitorChannel?.onPause()
        androidUpdateChannel?.onPause()
        super.onPause()
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        importPluginFileIfNeeded(intent)

        val activationUri = extractActivationUriString(intent) ?: return
        deliverActivationUri(activationUri)
    }

    private fun deliverActivationUri(activationUri: String) {
        if (dartActivationListenerReady && externalActivationChannel != null) {
            externalActivationChannel?.invokeMethod(
                EXTERNAL_ACTIVATION_METHOD,
                activationUri,
            )
            return
        }

        pendingActivationUris.add(activationUri)
    }

    override fun cleanUpFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        externalActivationChannel?.setMethodCallHandler(null)
        externalActivationChannel = null
        folderImportChannel?.dispose()
        folderImportChannel = null
        appExitInfoChannel?.dispose()
        appExitInfoChannel = null
        hangMonitorChannel?.dispose()
        hangMonitorChannel = null
        foregroundWorkChannel?.dispose()
        foregroundWorkChannel = null
        androidUpdateChannel?.dispose()
        androidUpdateChannel = null
        downloadNetworkChannel?.dispose()
        downloadNetworkChannel = null
        pdfFileExportChannel?.dispose()
        pdfFileExportChannel = null
        pluginFileExportChannel?.dispose()
        pluginFileExportChannel = null
        dartActivationListenerReady = false
        super.cleanUpFlutterEngine(flutterEngine)
    }

    private fun enqueueIntentUriIfNeeded(intent: Intent?) {
        val activationUri = extractActivationUriString(intent) ?: return
        if (!pendingActivationUris.contains(activationUri)) {
            pendingActivationUris.add(activationUri)
        }
    }

    private fun extractActivationUriString(intent: Intent?): String? {
        if (intent?.action != Intent.ACTION_VIEW) {
            return null
        }

        val data = intent.data ?: return null
        if (data.scheme?.lowercase() != OTZARIA_SCHEME) {
            return null
        }

        return data.toString()
    }

    // קובץ תוסף שנפתח מאפליקציה אחרת (issue #8231): מעתיקים אותו ברקע
    // ומעבירים ל-Dart כקישור install-local, כמו בשאר מערכות ההפעלה.
    private fun importPluginFileIfNeeded(intent: Intent?) {
        if (intent?.action != Intent.ACTION_VIEW) return
        val data = intent.data ?: return
        if (data.scheme != ContentResolver.SCHEME_CONTENT &&
            data.scheme != ContentResolver.SCHEME_FILE
        ) {
            return
        }

        Thread {
            val activationUri = try {
                val name = IncomingPluginFile.fileName(displayName(data)) ?: return@Thread
                val input = contentResolver.openInputStream(data) ?: return@Thread
                val file = IncomingPluginFile.copy(input, cacheDir, name, System.currentTimeMillis())
                IncomingPluginFile.installUri(file.absolutePath)
            } catch (e: Exception) {
                Log.w(TAG, "Failed to import opened plugin file", e)
                return@Thread
            }
            Handler(Looper.getMainLooper()).post { deliverActivationUri(activationUri) }
        }.start()
    }

    private fun displayName(data: Uri): String? {
        if (data.scheme == ContentResolver.SCHEME_FILE) return data.lastPathSegment
        return contentResolver.query(data, arrayOf(OpenableColumns.DISPLAY_NAME), null, null, null)
            ?.use { if (it.moveToFirst()) it.getString(0) else null }
            ?: data.lastPathSegment
    }

    companion object {
        private const val EXTERNAL_ACTIVATION_CHANNEL = "otzaria/external_activation"
        private const val GET_PENDING_URI_STRINGS_METHOD = "getPendingUriStrings"
        private const val EXTERNAL_ACTIVATION_METHOD = "externalActivation"
        private const val OTZARIA_SCHEME = "otzaria"
        private const val TAG = "MainActivity"
    }
}
