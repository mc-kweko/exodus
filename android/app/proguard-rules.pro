# Flutter ProGuard rules
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.embedding.engine.** { *; }
-keep class io.flutter.embedding.android.** { *; }

-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

-keep class com.supabase.** { *; }
-keep class com.google.android.play.core.** { *; }
-keep class io.flutter.embedding.engine.deferredcomponents.** { *; }

-keep class **.model.** { *; }
-keep class **.data.models.** { *; }
-keep class **.domain.entities.** { *; }

-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable

-optimizationpasses 5
-allowaccessmodification

-dontwarn okhttp3.**
-dontwarn retrofit2.**
-dontwarn com.google.android.play.**
-dontwarn android.os.**
