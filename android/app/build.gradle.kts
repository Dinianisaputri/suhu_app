plugins {
    id("com.android.application")
    id("kotlin-android")
<<<<<<< HEAD
    // Menggunakan ID plugin Google Services
    id("com.google.gms.google-services")
    // Flutter Gradle Plugin harus di paling bawah setelah Android & Kotlin
=======
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
>>>>>>> e400bc118aba4af3794c854bf4b7afdf94eff769
    id("dev.flutter.flutter-gradle-plugin")
}

android {
<<<<<<< HEAD
    namespace = "com.example.konversi_suhu_bloc"
=======
    namespace = "com.example.suhu_app"
>>>>>>> e400bc118aba4af3794c854bf4b7afdf94eff769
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
<<<<<<< HEAD
        // Application ID Anda: com.example.konversi_suhu_bloc
        applicationId = "com.example.konversi_suhu_bloc"
        
        // Sesuai Halaman 11 PDF: minSdk diubah ke 19
        minSdk = 19
=======
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.example.suhu_app"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
>>>>>>> e400bc118aba4af3794c854bf4b7afdf94eff769
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
<<<<<<< HEAD
=======
            // TODO: Add your own signing config for the release build.
            // Signing with the debug keys for now, so `flutter run --release` works.
>>>>>>> e400bc118aba4af3794c854bf4b7afdf94eff769
            signingConfig = signingConfigs.getByName("debug")
        }
    }
}

flutter {
    source = "../.."
}
<<<<<<< HEAD

dependencies {
    // Menambahkan Firebase BoM (Bill of Materials) agar versi library kompatibel
    implementation(platform("com.google.firebase:firebase-bom:33.1.0"))
    
    // Menambahkan library Firebase yang umum digunakan
    implementation("com.google.firebase:firebase-analytics")
    implementation("com.google.firebase:firebase-auth")
}
=======
>>>>>>> e400bc118aba4af3794c854bf4b7afdf94eff769
