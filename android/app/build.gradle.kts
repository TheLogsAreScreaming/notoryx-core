import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

val keystoreProperties = Properties()
val keystorePropertiesFile = rootProject.file("key.properties")
if (keystorePropertiesFile.exists()) {
    keystorePropertiesFile.inputStream().use { keystoreProperties.load(it) }
}

// Release builds must be signed with the real release key. A missing or
// incomplete android/key.properties used to fall back to the debug key
// without a word, which produced release APKs anyone could re-sign.
//
// Local or CI test builds that really want a debug-signed release APK must
// say so, either with the Gradle property notoryx.allowDebugSignedRelease=true
// (for example ORG_GRADLE_PROJECT_notoryx.allowDebugSignedRelease=true) or the
// environment variable NOTORYX_ALLOW_DEBUG_SIGNED_RELEASE=true.
val releaseKeyFields = listOf("storeFile", "storePassword", "keyAlias", "keyPassword")
val missingReleaseKeyFields = releaseKeyFields.filter {
    (keystoreProperties[it] as String?).isNullOrBlank()
}
val releaseStoreFile = (keystoreProperties["storeFile"] as String?)
    ?.takeIf { it.isNotBlank() }
    ?.let { file(it) }
val hasReleaseKey = keystorePropertiesFile.exists() &&
    missingReleaseKeyFields.isEmpty() &&
    releaseStoreFile?.isFile == true
val allowDebugSignedRelease =
    (findProperty("notoryx.allowDebugSignedRelease") as String?)?.toBoolean() == true ||
        System.getenv("NOTORYX_ALLOW_DEBUG_SIGNED_RELEASE")?.toBoolean() == true
val releaseKeyProblem = when {
    !keystorePropertiesFile.exists() ->
        "android/key.properties was not found"
    missingReleaseKeyFields.isNotEmpty() ->
        "android/key.properties is missing " + missingReleaseKeyFields.joinToString(", ")
    releaseStoreFile?.isFile != true ->
        "the keystore named in android/key.properties was not found: " + releaseStoreFile
    else -> null
}

android {
    namespace = "com.bastionmesh.bastion"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "29.0.14206865"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.bastionmesh.bastion"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        ndk {
            abiFilters += listOf("arm64-v8a")
        }
    }

    // `flutter build apk --target-platform android-arm64` builds the app and
    // the Flutter engine for arm64 only, but libraries that come prebuilt with
    // plugins (ONNX Runtime, the barcode scanner, USB serial) were still packed
    // for x86_64 and armeabi-v7a. Those copies cannot run without the app's own
    // code for the same processor, and added about 63 MB to the arm64 APK.
    // Flutter passes the processors it is building for as the Gradle property
    // "target-platform"; leave out prebuilt libraries for all the others. When
    // the property is not set (app bundle builds), nothing is left out.
    val abiByFlutterPlatform = mapOf(
        "android-arm" to "armeabi-v7a",
        "android-arm64" to "arm64-v8a",
        "android-x64" to "x86_64",
    )
    val builtAbis = (project.findProperty("target-platform") as String?)
        ?.split(',')
        ?.mapNotNull { abiByFlutterPlatform[it.trim()] }
        ?.toSet()
        .orEmpty()
    if (builtAbis.isNotEmpty()) {
        packaging {
            jniLibs {
                (abiByFlutterPlatform.values + "x86" - builtAbis).forEach { abi ->
                    excludes += "lib/$abi/**"
                }
            }
        }
    }

    signingConfigs {
        create("release") {
            if (hasReleaseKey) {
                storeFile = releaseStoreFile
                storePassword = keystoreProperties["storePassword"] as String?
                keyAlias = keystoreProperties["keyAlias"] as String?
                keyPassword = keystoreProperties["keyPassword"] as String?
            }
        }
    }

    buildTypes {
        release {
            signingConfig = if (hasReleaseKey) {
                signingConfigs.getByName("release")
            } else {
                // Only reached when the check below lets the build go on.
                signingConfigs.getByName("debug")
            }
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
        }
    }
}

flutter {
    source = "../.."
}

// Checked when a release task runs, not when Gradle configures the project,
// so debug builds, tests and analysis still work without a release key.
tasks.matching { it.name == "preReleaseBuild" }.configureEach {
    doFirst {
        if (releaseKeyProblem != null) {
            if (allowDebugSignedRelease) {
                logger.warn(
                    "WARNING: this release build is signed with the DEBUG key " +
                        "($releaseKeyProblem). Do not publish it.",
                )
            } else {
                throw GradleException(
                    "Release build stopped: $releaseKeyProblem.\n" +
                        "Release builds must be signed with the release key. " +
                        "Add android/key.properties (storeFile, storePassword, " +
                        "keyAlias, keyPassword), or for a test build that must " +
                        "not be published set NOTORYX_ALLOW_DEBUG_SIGNED_RELEASE=true " +
                        "or the Gradle property notoryx.allowDebugSignedRelease=true.",
                )
            }
        }
    }
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
