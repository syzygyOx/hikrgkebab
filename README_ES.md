# FSOCIETY Web — Android

Primera versión del navegador **FSOCIETY Web**, con una interfaz oscura inspirada en la estética de *Mr. Robot*: negro, rojo, tipografía monoespaciada y una pantalla de inicio propia.

## Funciones incluidas

- Navegación web mediante HTTPS y HTTP.
- Barra de direcciones: acepta URL o realiza búsquedas en Google.
- Pestañas: crear, cambiar y cerrar.
- Atrás, adelante, recargar e inicio.
- Pantalla de inicio FSOCIETY con buscador y accesos rápidos.
- Bloqueo de contenido mixto y cancelación de conexiones con errores de certificado.
- Acceso a archivos locales y geolocalización desactivados en el WebView.

## Importante sobre el motor

Esta versión **no tiene un motor de navegador propio**. Utiliza Android WebView, que normalmente se actualiza mediante Android System WebView o el componente correspondiente del sistema. Crear un motor 100 % propio y compatible con las webs modernas sería otro proyecto mucho mayor.

## Cómo generar el APK en Windows

1. Instala Android Studio.
2. Desde Android Studio, instala **Android SDK Platform 35** y **Android SDK Build-Tools 35** en `Tools > SDK Manager`.
3. Comprueba que tienes Java 17 o superior.
4. Haz doble clic en `build-apk.bat`. El script descarga la distribución oficial de Gradle 8.9 si hace falta y compila el proyecto. También puedes ejecutarlo desde PowerShell con ` .\build-apk.ps1 `.

El proyecto usa Android Gradle Plugin 8.7.3. El APK de depuración aparecerá en:

   ```text
   app\build\outputs\apk\debug\app-debug.apk
   ```

También puedes abrir la carpeta del proyecto desde Android Studio y ejecutar `Build > Build Bundle(s) / APK(s) > Build APK(s)`.

## Instalación en el teléfono

Copia `app-debug.apk` al móvil y ábrelo para instalarlo. Android puede pedir permiso para instalar aplicaciones desde esa fuente. Instala únicamente APK que hayas generado tú o cuyo origen te conste.

## Identidad de la aplicación

- Nombre: FSOCIETY Web
- Paquete: `com.fsociety.web`
- Versión: 1.0
- Android mínimo: 7.0 (API 24)

Este proyecto es un homenaje de estilo hecho por fans; no incluye logotipos, imágenes ni recursos oficiales de la serie.
