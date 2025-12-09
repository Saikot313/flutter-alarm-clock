plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.flutter_alarm"
    compileSdk = 35
    ndkVersion = "27.0.12077973"

    defaultConfig {
        applicationId = "com.example.flutter_alarm"
        minSdk = 21
        targetSdk = 34
        versionCode = 1
        versionName = "1.0"
    }

    // ✅ একটাই compileOptions ব্লক রাখো, এর ভেতরেই desugaring অন করলাম
    compileOptions {
        // Java ভার্সন (তুমি চাইলে 1_8-ও রাখতে পারো, তবে KotlinOptions-এর সাথে মিলিয়ে নিও)
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11

        // 👇 flutter_local_notifications এর জন্য জরুরি
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        // একই Java ভার্সন – উপরের সাথে match করতে হবে
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    buildTypes {
        release {
            // Signing with the debug keys for now, so `flutter run --release` works.
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

// 👇 এই ব্লকটা android {} আর flutter {} এর বাইরে, একদম নিচে থাকবে
dependencies {
    implementation("org.jetbrains.kotlin:kotlin-stdlib")

    // 👇 desugaring লাইব্রেরি – এর জন্যই আগের এররটা আসছিল
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")
}
