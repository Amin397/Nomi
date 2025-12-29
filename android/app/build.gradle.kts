plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services") // بدون version
}

android {
    namespace = "com.knwmeapp.knwme"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = "27.0.12077973"

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.knwmeapp.knwme"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // تعریف Product Flavors
    flavorDimensions += "environment"

    productFlavors {
        create("dev") {
            dimension = "environment"
            // اگه می‌خوای package name متفاوت باشه، خط زیر رو uncomment کن
            // و یک app جدید در Firebase Console اضافه کن
            // applicationIdSuffix = ".dev"
            resValue("string", "app_name", "KnwMe Dev")
            manifestPlaceholders["appName"] = "KnwMe Dev"
        }
        create("prod") {
            dimension = "environment"
            resValue("string", "app_name", "KnwMe")
            manifestPlaceholders["appName"] = "KnwMe"
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    implementation(platform("com.google.firebase:firebase-bom:34.5.0"))
    implementation("com.google.firebase:firebase-analytics")
    implementation("com.google.firebase:firebase-messaging")
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
