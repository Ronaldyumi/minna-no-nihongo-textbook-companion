package com.ronaldyumi.minna_no_nihongo_learning_app

import android.content.pm.ApplicationInfo
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.util.Log
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import org.json.JSONObject

class MainActivity : FlutterActivity() {
    private class Playback(
        val clip: String,
        val speed: Float,
        val player: MediaPlayer,
        val result: MethodChannel.Result,
        var prepared: Boolean = false,
    )

    private var active: Playback? = null
    private var channel: MethodChannel? = null
    private val audioPreferences by lazy { getSharedPreferences("mnn-study-audio", MODE_PRIVATE) }
    private fun selectedVoice(): String =
        if (audioPreferences.getString("study-voice", "mei") == "nitech") "nitech" else "mei"
    private val studyClips by lazy {
        JSONObject(assets.open("study_audio_index.json").bufferedReader(Charsets.UTF_8).use { it.readText() })
    }
    private val allowedClip = Regex("""(?:scene-\d+-line-\d+|study-[0-9a-f]{16}|kana-[a-z]{1,3})\.mp3""")

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        channel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            "mnn/offline_dialogue_audio",
        ).also { bridge ->
            bridge.setMethodCallHandler { call, result ->
                when (call.method) {
                    "play" -> play(
                        call.argument<String>("text"),
                        call.argument<Int>("scene"),
                        call.argument<Int>("line"),
                        call.argument<Double>("rate"),
                        call.argument<String>("voice"),
                        result,
                    )
                    "getStudyVoice" -> result.success(selectedVoice())
                    "setStudyVoice" -> {
                        val voice = call.arguments as? String
                        if (voice == "mei" || voice == "nitech") {
                            audioPreferences.edit().putString("study-voice", voice).apply()
                            result.success(true)
                        } else {
                            result.success(false)
                        }
                    }
                    "stop" -> {
                        stop("stopped")
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }
        }
    }

    private fun play(text: String?, scene: Int?, line: Int?, rate: Double?, voice: String?, result: MethodChannel.Result) {
        if (rate != 1.0 && rate != 0.75) {
            result.success("unavailable")
            return
        }
        val clip = if (scene != null && scene > 0 && line != null && line in 1..3) {
            "scene-$scene-line-$line.mp3"
        } else {
            runCatching { studyClips.optString(text.orEmpty()) }.getOrDefault("")
        }
        if (!allowedClip.matches(clip)) {
            result.success("unavailable")
            return
        }
        stop("stopped")
        val filename = if ((voice ?: selectedVoice()) == "nitech") "v2-$clip" else clip
        val speed = if (rate == 0.75) 0.75f else 1.0f
        val player = try {
            MediaPlayer()
        } catch (_: Exception) {
            result.success("error")
            return
        }
        val playback = Playback(filename, speed, player, result)
        active = playback
        try {
            player.setAudioAttributes(AudioAttributes.Builder()
                .setUsage(AudioAttributes.USAGE_MEDIA)
                .setContentType(AudioAttributes.CONTENT_TYPE_SPEECH)
                .build())
            player.setOnErrorListener { _, _, _ ->
                finish(playback, "error")
                true
            }
            player.setOnCompletionListener { finish(playback, "played") }
            player.setOnPreparedListener {
                if (active === playback) {
                    try {
                        playback.prepared = true
                        player.playbackParams = player.playbackParams
                            .setSpeed(speed).setPitch(1.0f)
                        player.start()
                        mark(playback, "playing")
                    } catch (_: Exception) {
                        finish(playback, "error")
                    }
                }
            }
            assets.openFd(filename).use { fd ->
                player.setDataSource(fd.fileDescriptor, fd.startOffset, fd.length)
            }
            player.prepareAsync()
        } catch (_: Exception) {
            finish(playback, "error")
        }
    }

    private fun mark(playback: Playback, state: String) {
        if ((applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE) == 0) return
        val duration = if (playback.prepared) runCatching { playback.player.duration }.getOrDefault(-1) else -1
        val elapsed = if (playback.prepared) runCatching { playback.player.currentPosition }.getOrDefault(-1) else -1
        val actual = if (playback.prepared) runCatching { playback.player.playbackParams }.getOrNull() else null
        Log.i("MnnOfflineAudio", "state=$state clip=${playback.clip} rate=${playback.speed} " +
            "actual=${actual?.speed} pitch=${actual?.pitch} duration=$duration position=$elapsed")
    }

    private fun finish(playback: Playback, state: String) {
        if (active !== playback) return
        active = null
        mark(playback, state)
        playback.player.release()
        playback.result.success(state)
    }

    private fun stop(state: String) {
        active?.let { finish(it, state) }
    }

    override fun onPause() {
        stop("background")
        super.onPause()
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        stop("stopped")
        channel?.setMethodCallHandler(null)
        channel = null
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
