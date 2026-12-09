import java.util.Properties

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.devtools.ksp")
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
}

android {
    namespace = "com.xocami.keepsift"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.xocami.keepsift"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 30
        targetSdk = 36
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        // Real AdMob app ID (docs/PLAY_CONSOLE_SETUP.md); debug overrides it with Google's test ID.
        manifestPlaceholders["admobAppId"] = "ca-app-pub-6788084596628041~4586015095"
        testInstrumentationRunner = "androidx.test.runner.AndroidJUnitRunner"
    }

    // In-app language picker needs every language installed (SYSTEM_DESIGN §16.2).
    bundle {
        language {
            enableSplit = false
        }
    }

    // Robolectric reads the generated strings and drawables.
    testOptions {
        unitTests.isIncludeAndroidResources = true
    }

    // The migration test opens the committed schemas; debug only, so the release app does not carry them.
    sourceSets.getByName("debug").assets.srcDir("$projectDir/schemas")

    // Upload key for Play App Signing; key.properties is git-ignored (docs/PLAY_CONSOLE_SETUP.md).
    val keyProps = Properties().apply {
        rootProject.file("key.properties").takeIf { it.exists() }?.inputStream()?.use { load(it) }
    }
    signingConfigs {
        if (keyProps.isNotEmpty()) {
            create("upload") {
                storeFile = rootProject.file(keyProps.getProperty("storeFile"))
                storePassword = keyProps.getProperty("storePassword")
                keyAlias = keyProps.getProperty("keyAlias")
                keyPassword = keyProps.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        debug {
            manifestPlaceholders["admobAppId"] = "ca-app-pub-3940256099942544~3347511713"
        }
        release {
            // Without key.properties, debug keys keep `flutter run --release` working; Play rejects such a bundle.
            signingConfig = signingConfigs.findByName("upload") ?: signingConfigs.getByName("debug")
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

// Committed so a later version can be written as a migration (§6).
ksp {
    arg("room.schemaLocation", "$projectDir/schemas")
}

flutter {
    source = "../.."
}

dependencies {
    implementation("androidx.room:room-runtime:2.8.5")
    ksp("androidx.room:room-compiler:2.8.5")
    testImplementation("junit:junit:4.13.2")
    testImplementation("androidx.room:room-testing:2.8.5")
    testImplementation("org.robolectric:robolectric:4.18.1")
    testImplementation("androidx.test:core:1.7.0")
    androidTestImplementation("junit:junit:4.13.2")
    androidTestImplementation("androidx.test:core:1.7.0")
    androidTestImplementation("androidx.test:runner:1.7.0")
    androidTestImplementation("androidx.test:rules:1.7.0")
    androidTestImplementation("androidx.test.ext:junit:1.3.0")
    androidTestImplementation("androidx.test.uiautomator:uiautomator:2.3.0")
}

// DHashCalibrationTest runs only with -Pdataset=<dir>, SimilarGroupsBenchmarkTest only with
// -Pbenchmark=true (docs/DHASH_CALIBRATION.md).
tasks.withType<Test>().configureEach {
    providers.gradleProperty("dataset").orNull?.let { systemProperty("dataset", file(it).absolutePath) }
    providers.gradleProperty("benchmark").orNull?.let { systemProperty("benchmark", it) }
    systemProperty("reportDir", layout.buildDirectory.dir("reports").get().asFile.absolutePath)
}

// Unit tests compile against android.jar alone; the calibration test decodes JPEG with javax.imageio.
tasks.withType<org.jetbrains.kotlin.gradle.tasks.KotlinCompile>()
    .matching { it.name.endsWith("UnitTestKotlin") }
    .configureEach { compilerOptions.noJdk.set(false) }
