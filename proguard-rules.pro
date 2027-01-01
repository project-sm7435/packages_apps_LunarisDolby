-dontobfuscate
-keepattributes SourceFile,LineNumberTable,*Annotation*

-keep class org.lunaris.dolby.BootCompletedReceiver { *; }
-keep class org.lunaris.dolby.ui.DolbyActivity { *; }
-keep class org.lunaris.dolby.provider.SummaryProvider { *; }
-keep class org.lunaris.dolby.tile.DolbyTileService { *; }
-keep class org.lunaris.dolby.service.** { *; }
-keep class org.lunaris.dolby.audio.** { *; }
-keep class org.lunaris.dolby.domain.models.** { *; }

-dontwarn android.os.SystemProperties
-dontwarn android.media.audiofx.AudioEffect
-dontwarn android.media.AudioManager
-dontwarn com.android.okhttp.**
