plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.login_page"
    compileSdk = 35 // تأكد من استخدام النسخة المتوافقة من SDK (كما في flutter doctor)
    ndkVersion = "21.3.6528147" // تحديد النسخة المناسبة من NDK يدويًا هنا، تأكد من أنها مثبتة

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        applicationId = "com.example.login_page"
        minSdk = 21 // أو النسخة التي تناسبك حسب مشروعك
        targetSdk = 33 // تأكد من توافقه مع flutter doctor
        versionCode = 1
        versionName = "1.0.0"
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.." // تأكد من المسار الصحيح للمصدر
}
