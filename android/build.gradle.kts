// 1. Bagian Plugins paling atas
plugins {
    id("com.google.gms.google-services") version "4.4.1" apply false
}

// 2. Konfigurasi Repositori
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// 3. Pengaturan Build Directory (Struktur Flutter)
val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

// 4. Task Clean
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}