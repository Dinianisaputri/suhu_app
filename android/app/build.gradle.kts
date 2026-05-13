plugins {
    id("com.android.application")
    id("kotlin-android")
    // Menggunakan ID plugin Google Services
    id("com.google.gms.google-services")
    // Flutter Gradle Plugin harus di paling bawah setelah Android & Kotlin
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.konversi_suhu_bloc"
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
        // Application ID Anda: com.example.konversi_suhu_bloc
        applicationId = "com.example.konversi_suhu_bloc"
        
        // Sesuai Halaman 11 PDF: minSdk diubah ke 19
        minSdk = 19
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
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
    // Menambahkan Firebase BoM (Bill of Materials) agar versi library kompatibel
    implementation(platform("com.google.firebase:firebase-bom:33.1.0"))
    
    // Menambahkan library Firebase yang umum digunakan
    implementation("com.google.firebase:firebase-analytics")
    implementation("com.google.firebase:firebase-auth")
}