package com.el3almey.el3almey_download_manager_mobile

import android.os.Environment
import android.os.Handler
import android.os.Looper
import com.yausername.youtubedl_android.FFmpeg
import com.yausername.youtubedl_android.YoutubeDL
import com.yausername.youtubedl_android.YoutubeDLRequest
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.util.UUID
import java.util.concurrent.Executors

class MainActivity : FlutterActivity(), MethodChannel.MethodCallHandler, EventChannel.StreamHandler {
    private val worker = Executors.newSingleThreadExecutor()
    private val mainHandler = Handler(Looper.getMainLooper())
    private var eventSink: EventChannel.EventSink? = null
    private var initialized = false
    private var activeProcessId: String? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, ENGINE_CHANNEL).setMethodCallHandler(this)
        EventChannel(flutterEngine.dartExecutor.binaryMessenger, PROGRESS_CHANNEL).setStreamHandler(this)
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "initialize" -> worker.execute {
                try {
                    initializeEngine()
                    mainHandler.post { result.success(mapOf("ready" to true)) }
                } catch (error: Exception) {
                    mainHandler.post { result.error("ENGINE_INIT", error.message ?: "Engine initialization failed", null) }
                }
            }
            "analyze" -> {
                val url = call.argument<String>("url")?.trim()
                if (url.isNullOrBlank()) {
                    result.error("INVALID_URL", "A valid URL is required.", null)
                    return
                }
                worker.execute {
                    try {
                        initializeEngine()
                        val analysisRequest = YoutubeDLRequest(url)
                        analysisRequest.addOption("--no-playlist")
                        val info = YoutubeDL.getInstance().getInfo(analysisRequest)
                        val formats = info.formats.orEmpty().mapNotNull { format ->
                            val id = format.formatId ?: return@mapNotNull null
                            mapOf(
                                "formatId" to id,
                                "format" to (format.format ?: ""),
                                "ext" to (format.ext ?: ""),
                                "height" to format.height,
                                "width" to format.width,
                                "fps" to format.fps,
                                "vcodec" to (format.vcodec ?: ""),
                                "acodec" to (format.acodec ?: ""),
                                "filesize" to maxOf(format.fileSize, format.fileSizeApproximate),
                                "tbr" to format.tbr
                            )
                        }
                        val response = mapOf(
                            "title" to (info.title ?: "Untitled media"),
                            "uploader" to (info.uploader ?: ""),
                            "duration" to info.duration,
                            "thumbnail" to (info.thumbnail ?: ""),
                            "webpageUrl" to (info.webpageUrl ?: url),
                            "formats" to formats
                        )
                        mainHandler.post { result.success(response) }
                    } catch (error: Exception) {
                        mainHandler.post { result.error("ANALYZE_FAILED", error.message ?: "Unable to analyze this link.", null) }
                    }
                }
            }
            "download" -> {
                val url = call.argument<String>("url")?.trim()
                if (url.isNullOrBlank()) {
                    result.error("INVALID_URL", "A valid URL is required.", null)
                    return
                }
                val mediaType = call.argument<String>("mediaType") ?: "Video"
                val formatId = call.argument<String>("formatId")
                val extension = call.argument<String>("extension") ?: if (mediaType == "Audio") "mp3" else "mp4"
                val customName = call.argument<String>("customName")?.trim().orEmpty()
                val audioQuality = call.argument<String>("audioQuality") ?: "192K"
                val processId = UUID.randomUUID().toString()
                activeProcessId = processId
                worker.execute {
                    try {
                        initializeEngine()
                        val downloadRoot = File(getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS), "El3Almey")
                        if (!downloadRoot.exists() && !downloadRoot.mkdirs()) {
                            throw IllegalStateException("Cannot create the download folder.")
                        }
                        val safeName = customName.replace(Regex("[\\\\/:*?\\"<>|]"), "_")
                        val outputName = if (safeName.isNotBlank()) "$safeName.%(ext)s" else "%(title)s.%(ext)s"
                        val request = YoutubeDLRequest(url)
                        request.addOption("--no-playlist")
                        request.addOption("--newline")
                        request.addOption("-o", File(downloadRoot, outputName).absolutePath)
                        if (mediaType == "Audio") {
                            request.addOption("-f", "bestaudio/best")
                            request.addOption("-x")
                            request.addOption("--audio-format", extension.lowercase())
                            request.addOption("--audio-quality", audioQuality)
                        } else {
                            val selection = if (!formatId.isNullOrBlank()) {
                                "$formatId+bestaudio/$formatId/bestvideo+bestaudio/best"
                            } else {
                                "bestvideo+bestaudio/best"
                            }
                            request.addOption("-f", selection)
                            request.addOption("--merge-output-format", extension.lowercase())
                        }
                        YoutubeDL.getInstance().execute(request, processId) { progress, eta, line ->
                            publish(mapOf(
                                "processId" to processId,
                                "status" to "progress",
                                "progress" to progress,
                                "eta" to eta,
                                "line" to line
                            ))
                        }
                        publish(mapOf("processId" to processId, "status" to "completed", "progress" to 100.0))
                    } catch (error: Exception) {
                        publish(mapOf(
                            "processId" to processId,
                            "status" to "failed",
                            "message" to (error.message ?: "Download failed.")
                        ))
                    } finally {
                        if (activeProcessId == processId) activeProcessId = null
                    }
                }
                result.success(mapOf("started" to true, "processId" to processId))
            }
            "cancel" -> {
                val processId = call.argument<String>("processId") ?: activeProcessId
                val canceled = processId != null && YoutubeDL.getInstance().destroyProcessById(processId)
                result.success(mapOf("canceled" to canceled))
            }
            else -> result.notImplemented()
        }
    }

    private fun initializeEngine() {
        if (initialized) return
        YoutubeDL.getInstance().init(applicationContext)
        FFmpeg.getInstance().init(applicationContext)
        initialized = true
    }

    private fun publish(event: Map<String, Any?>) {
        mainHandler.post { eventSink?.success(event) }
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        eventSink = events
    }

    override fun onCancel(arguments: Any?) {
        eventSink = null
    }

    override fun onDestroy() {
        worker.shutdownNow()
        super.onDestroy()
    }

    companion object {
        private const val ENGINE_CHANNEL = "com.el3almey.download/engine"
        private const val PROGRESS_CHANNEL = "com.el3almey.download/progress"
    }
}
