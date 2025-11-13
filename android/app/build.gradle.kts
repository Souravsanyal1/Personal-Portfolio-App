// android/app/build.gradle.kts

plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // apply the google services plugin for this module (no version here)
    id("com.google.gms.google-services")
}

android {
    namespace = "com.example.sourav_project.sourav_project" // <- verify this matches your package name
    compileSdk = 33

    defaultConfig {
        applicationId = "com.example.sourav_project.sourav_project" // <- must match Firebase registration
        minSdk = 21
        targetSdk = 33
        versionCode = 1
        versionName = "1.0"
    }

    // keep other android config as you had it (buildTypes, signingConfigs, etc.)
}

dependencies {
    implementation(platform("com.google.firebase:firebase-bom:34.5.0")) // BoM version — optional but recommended

    // if you want native firebase analytics etc
    implementation("com.google.firebase:firebase-analytics-ktx")

    // your other dependencies...
}
