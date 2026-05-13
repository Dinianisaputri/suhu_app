<<<<<<< HEAD
// 1. Bagian Plugins paling atas
plugins {
    id("com.google.gms.google-services") version "4.4.1" apply false
}

// 2. Konfigurasi Repositori
=======
>>>>>>> e400bc118aba4af3794c854bf4b7afdf94eff769
allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

<<<<<<< HEAD
// 3. Pengaturan Build Directory (Struktur Flutter)
=======
>>>>>>> e400bc118aba4af3794c854bf4b7afdf94eff769
val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
<<<<<<< HEAD

=======
>>>>>>> e400bc118aba4af3794c854bf4b7afdf94eff769
subprojects {
    project.evaluationDependsOn(":app")
}

<<<<<<< HEAD
// 4. Task Clean
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
=======
tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
>>>>>>> e400bc118aba4af3794c854bf4b7afdf94eff769
