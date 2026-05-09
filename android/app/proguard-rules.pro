# Flutter ProGuard rules
-keep class io.flutter.app.** { *; }
-keep class io.flutter.plugin.** { *; }
-keep class io.flutter.embedding.engine.** { *; }
-keep class io.flutter.embedding.android.** { *; }
-keep class io.flutter.embedding.engine.renderer.** { *; }

-keepclassmembers class * {
    @android.webkit.JavascriptInterface <methods>;
}

# Supabase and authentication
-keep class com.supabase.** { *; }
-keep class com.google.android.gms.** { *; }
-keep class com.google.firebase.** { *; }

# Play Store and core libraries
-keep class com.google.android.play.core.** { *; }
-keep class io.flutter.embedding.engine.deferredcomponents.** { *; }

# App models, entities, and data structures
-keep class **.model.** { *; }
-keep class **.data.models.** { *; }
-keep class **.domain.entities.** { *; }
-keep class **.domain.repositories.** { *; }
-keep class **.presentation.** { *; }

# Preserve line numbers for debugging
-keepattributes *Annotation*
-keepattributes SourceFile,LineNumberTable
-keepattributes LocalVariableTable,LocalVariableTypeTable
-keepattributes RuntimeVisibleAnnotations,RuntimeVisibleParameterAnnotations

# Optimization settings
-optimizationpasses 5
-allowaccessmodification
-repackageclasses ''

# Suppress warnings from external libraries
-dontwarn okhttp3.**
-dontwarn retrofit2.**
-dontwarn com.google.android.play.**
-dontwarn android.os.**
-dontwarn android.net.**
-dontwarn androidx.lifecycle.**

# Preserve Riverpod provider classes
-keep class ** extends io.flutter.embedding.engine.FlutterEngine { *; }
-keep interface ** { *; }

# Verbose logging for debugging on different architectures
-verbose

