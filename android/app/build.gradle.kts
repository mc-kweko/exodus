plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.exodus.ug.exodus_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.exodus.ug.exodus_app"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
            // Enable aggressive code shrinking and resource shrinking for smaller release builds.
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                file("proguard-rules.pro")
            )
        }
        debug {
            isMinifyEnabled = false
            isShrinkResources = false
        }
    }

    // Configure architecture splits for maximum device compatibility
    // Generates separate APKs for different CPU architectures:
    // - arm64-v8a: 64-bit ARM (most modern Android phones)
    // - armeabi-v7a: 32-bit ARM (older/budget Android devices)
    // - x86_64: 64-bit Intel Atom (Android emulators and some tablets)
    // This ensures the app works on all device architectures while minimizing APK size
    bundle {
        density {
            enableSplit = true
        }
        abi {
            enableSplit = true
        }
        language {
            enableSplit = true
        }
    }

    // Define supported ABIs for better device compatibility
    // Note: arm64-v8a is primary; others are fallbacks
    flavorDimensions += "abi"
    productFlavors {
        create("armv8") {
            dimension = "abi"
            ndk.abiFilters += "arm64-v8a"
        }
        create("armv7") {
            dimension = "abi"
            ndk.abiFilters += "armeabi-v7a"
        }
        create("x86_64") {
            dimension = "abi"
            ndk.abiFilters += "x86_64"
        }
        create("universal") {
            dimension = "abi"
            // Universal build includes all architectures in a single APK
            // Larger but maximum compatibility
            ndk.abiFilters += listOf("arm64-v8a", "armeabi-v7a", "x86_64")
        }
    }

}

flutter {
    source = "../.."
}

dependencies {
    // Required for Play Store deferred components used by the Flutter engine.
    implementation("com.google.android.play:core:1.10.3")
    implementation("com.google.android.play:core-ktx:1.8.1")
}
