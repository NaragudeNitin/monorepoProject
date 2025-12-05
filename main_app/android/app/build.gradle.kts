plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.main_app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.mainApp"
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
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.0.4")
}

// Auto-copy google-services.json from repository assets if present
// This allows keeping credentials in a single folder: main_app/assets_notifications
tasks.register("copyGoogleServicesJson") {
    val src = project.rootProject.file("../assets_notifications/google-services.json")
    val dest = project.layout.projectDirectory.file("google-services.json").asFile

    // Avoid marking the entire module directory as an output; declare a single file output instead
    inputs.file(src)
    outputs.file(dest)

    onlyIf { src.exists() }

    doLast {
        src.copyTo(dest, overwrite = true)
    }
}

// Ensure Flutter compile tasks run after the copy when needed
tasks.matching { it.name == "compileFlutterBuildDebug" || it.name == "compileFlutterBuildRelease" }.configureEach {
    dependsOn("copyGoogleServicesJson")
}

// Ensure Google Services processing tasks depend on the copy
tasks.matching { it.name == "processDebugGoogleServices" || it.name == "processReleaseGoogleServices" }.configureEach {
    dependsOn("copyGoogleServicesJson")
}
