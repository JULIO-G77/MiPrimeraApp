# Mi primera app Android (Java)

Aplicación nativa mínima: muestra un mensaje de bienvenida y un botón que cuenta pulsaciones y muestra un Toast.

1. Instalar JDK 17 y Android Studio.
2. Android Studio → Open → esta carpeta → esperar la sincronización de Gradle.
3. Elegir un emulador o un celular y pulsar Run (▶).
4. APK: Build → Build Bundle(s) / APK(s) → Build APK(s) → `app/build/outputs/apk/debug/app-debug.apk`.

Requisitos: minSdk 26 (Android 8.0), compileSdk 34, Java 17.

## Compilar y ejecutar en la nube con GitHub Actions (sin instalar nada)

1. Cree un repositorio nuevo en GitHub (por ejemplo `MiPrimeraApp`) y suba **todo el contenido de esta carpeta**, incluida la carpeta oculta `.github`.
2. Entre a la pestaña **Actions** → **Compilar y ejecutar la app Android** → **Run workflow**.
3. Espere unos 10 a 15 minutos hasta que aparezca el visto verde.
4. En la parte de abajo de la ejecución, sección **Artifacts**, descargue:
   - **APK-MiPrimeraApp**: contiene `app-debug.apk` y el registro de compilación.
   - **Evidencias-ejecucion**: capturas de la app ejecutándose en un emulador Android y registros.
