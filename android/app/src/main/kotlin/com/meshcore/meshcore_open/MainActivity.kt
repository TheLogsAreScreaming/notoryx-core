package com.meshcore.meshcore_open

import android.net.Uri
import android.view.WindowManager
import androidx.activity.result.contract.ActivityResultContracts
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.io.File
import kotlin.concurrent.thread

class MainActivity : FlutterFragmentActivity() {
    private val usbFunctions by lazy { MeshcoreUsbFunctions(this) }
    private val compassFunctions by lazy { CompassFunctions(this) }

    // "Save as": the system picker returns where the user wants the file,
    // then the app's own temp file is copied there.
    private var pendingSave: Pair<File, MethodChannel.Result>? = null
    private val createDocument =
        registerForActivityResult(ActivityResultContracts.CreateDocument("application/json")) { uri ->
            val pending = pendingSave
            pendingSave = null
            if (pending != null) copyToDocument(pending.first, uri, pending.second)
        }

    private fun copyToDocument(source: File, uri: Uri?, result: MethodChannel.Result) {
        if (uri == null) {
            result.success(false)
            return
        }
        thread {
            try {
                val out = contentResolver.openOutputStream(uri, "wt")
                    ?: throw java.io.IOException("no output stream")
                out.use { stream -> source.inputStream().use { it.copyTo(stream) } }
                runOnUiThread { result.success(true) }
            } catch (e: Exception) {
                runOnUiThread { result.error("save_failed", e.javaClass.simpleName, null) }
            }
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        usbFunctions.configureFlutterEngine(flutterEngine)
        compassFunctions.configureFlutterEngine(flutterEngine)
        SecretClipboard.register(this, flutterEngine.dartExecutor.binaryMessenger)
        // Back on the first screen sends the app to the background (like
        // Home) instead of closing it, which would drop the radio link.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "notoryx/app_task")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "moveTaskToBack" -> result.success(moveTaskToBack(true))
                    else -> result.notImplemented()
                }
            }
        // Saves a file the app wrote in its cache to a place the user picks.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "notoryx/save_document")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "save" -> {
                        val path = call.argument<String>("path")
                        val name = call.argument<String>("name")
                        val source = path?.let { File(it).canonicalFile }
                        val inCache = source != null &&
                            source.path.startsWith(cacheDir.canonicalPath + File.separator)
                        if (source == null || name.isNullOrEmpty() || !inCache || !source.isFile) {
                            result.error("bad_args", "path must be a file in the app cache", null)
                        } else if (pendingSave != null) {
                            result.error("busy", "a save is already open", null)
                        } else {
                            pendingSave = Pair(source, result)
                            try {
                                createDocument.launch(name)
                            } catch (e: Exception) {
                                pendingSave = null
                                result.error("no_picker", e.javaClass.simpleName, null)
                            }
                        }
                    }
                    else -> result.notImplemented()
                }
            }
        // Screens holding secrets (SARNEG code words) block screenshots,
        // screen recording and the recent-apps preview while they're open.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "notoryx/screen_privacy")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "setSecure" -> {
                        if (call.arguments == true) {
                            window.addFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        } else {
                            window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                        }
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    override fun onDestroy() {
        usbFunctions.dispose()
        compassFunctions.dispose()
        super.onDestroy()
    }

    override fun onResume() {
        super.onResume()
        // Backstop for the scheduled clipboard clear (see SecretClipboard).
        SecretClipboard.clearIfDue(this)
    }
}
