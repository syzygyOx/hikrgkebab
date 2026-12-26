# Compilar FSOCIETY Web desde el móvil con GitHub

1. Entra en https://github.com e inicia sesión o crea una cuenta.
2. Pulsa **+** y elige **New repository**.
3. Pon como nombre `FSOCIETY-Web`, selecciona **Public** o **Private** y pulsa **Create repository**.
4. En el repositorio, pulsa **Add file** > **Upload files**.
5. Descomprime `FSOCIETY-Web-Android.zip` en el móvil. Sube el CONTENIDO de la carpeta `FSOCIETY-Web-Android` (incluida la carpeta oculta `.github`, que contiene el flujo de compilación). No subas la carpeta exterior como una carpeta anidada.
6. Baja hasta **Commit changes** y confirma la subida en la rama `main`.
7. Abre la pestaña **Actions** del repositorio. Selecciona **Build FSOCIETY Web APK** y pulsa **Run workflow** si no se ha iniciado automáticamente.
8. Espera a que termine el trabajo con una marca verde. Abre la ejecución y baja hasta **Artifacts**.
9. Descarga `FSOCIETY-Web-APK`. Descomprime ese archivo y encontrarás `app-debug.apk`.
10. Abre el APK en tu Android para instalarlo. Si Android lo solicita, permite la instalación desde el navegador o gestor de archivos que utilizaste.

Si GitHub no muestra la carpeta `.github`, activa en el selector de archivos del móvil la opción para mostrar archivos ocultos. También puedes abrir el ZIP y confirmar que contiene `.github/workflows/android-apk.yml`.

La compilación genera un APK de depuración para pruebas. No es una versión firmada para publicación en Google Play.
