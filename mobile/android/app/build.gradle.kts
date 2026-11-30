import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

// [Sessão 55 — Item 10] Lê as credenciais de assinatura de mobile/android/key.properties.
// O arquivo fica fora do git (ver .gitignore: **/android/key.properties) e contém:
//   storePassword, keyPassword, keyAlias, storeFile (caminho relativo a mobile/android/)
val keystorePropertiesFile = rootProject.file("key.properties")
val keystoreProperties = Properties()
if (keystorePropertiesFile.exists()) {
    keystoreProperties.load(FileInputStream(keystorePropertiesFile))
}

android {
    // [Sessão 43] package trocado de com.example.rumo_mobile -> br.com.rumo.app
    namespace = "br.com.rumo.app"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // [Sessão 43] applicationId trocado; TODO do Flutter removido (era o pedido de troca)
        applicationId = "br.com.rumo.app"
        // You can update the following values to match your application needs.
        // For more information, see: [flutter.dev](https://flutter.dev/to/review-gradle-config)
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // [Sessão 55 — Item 10] Assinatura de release com o keystore real.
    signingConfigs {
        create("release") {
            if (keystorePropertiesFile.exists()) {
                storeFile = file(keystoreProperties.getProperty("storeFile"))
                storePassword = keystoreProperties.getProperty("storePassword")
                keyAlias = keystoreProperties.getProperty("keyAlias")
                keyPassword = keystoreProperties.getProperty("keyPassword")
            }
        }
    }

    buildTypes {
        release {
            if (!keystorePropertiesFile.exists()) {
                throw GradleException(
                    "key.properties não encontrado em mobile/android/. " +
                    "Crie o arquivo com storePassword, keyPassword, keyAlias e storeFile " +
                    "antes de rodar um build de release. Ver Seção 8.3 do handoff (Item 10)."
                )
            }
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

flutter {
    source = "../.."
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}