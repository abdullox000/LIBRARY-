// Root-level build.gradle.kts file (Kotlin DSL)

buildscript {
    repositories {
        google()       // ✅ Google repository — kerak
        mavenCentral() // ✅ Maven repository — qo‘shimcha kerakli kutubxonalar uchun
    }

    dependencies {
        classpath("com.android.tools.build:gradle:8.0.2")          // ✅ Android build tools
        classpath("com.google.gms:google-services:4.3.15")         // ✅ Firebase uchun
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// (Optional) Build katalogini o‘zgartirish — kerak bo‘lsa
val newBuildDir = rootProject.layout.buildDirectory.dir("../../build").get()
rootProject.layout.buildDirectory.set(newBuildDir)

subprojects {
    val newSubprojectBuildDir = newBuildDir.dir(project.name)
    project.layout.buildDirectory.set(newSubprojectBuildDir)
}

subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
