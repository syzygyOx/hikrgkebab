$ErrorActionPreference = 'Stop'
$GradleVersion = '8.9'
$ToolsDir = Join-Path $PSScriptRoot '.tools'
$GradleDir = Join-Path $ToolsDir "gradle-$GradleVersion"
$GradleBat = Join-Path $GradleDir 'bin\gradle.bat'

Write-Host '=== FSOCIETY Web // APK BUILDER ===' -ForegroundColor Red

# Locate Android SDK installed through Android Studio.
$sdkCandidates = @($env:ANDROID_SDK_ROOT, $env:ANDROID_HOME, (Join-Path $env:LOCALAPPDATA 'Android\Sdk')) | Where-Object { $_ }
$sdk = $sdkCandidates | Where-Object { Test-Path (Join-Path $_ 'platforms\android-35\android.jar') } | Select-Object -First 1
if (-not $sdk) {
    throw 'No encuentro Android SDK Platform 35. Abre Android Studio > Tools > SDK Manager e instala Android SDK Platform 35 y Build-Tools 35.'
}
$env:ANDROID_HOME = $sdk
$env:ANDROID_SDK_ROOT = $sdk
Write-Host "Android SDK: $sdk" -ForegroundColor DarkGray

# Download the official Gradle distribution if it is not already present.
if (-not (Test-Path $GradleBat)) {
    New-Item -ItemType Directory -Force -Path $ToolsDir | Out-Null
    $zip = Join-Path $ToolsDir "gradle-$GradleVersion-bin.zip"
    $url = "https://services.gradle.org/distributions/gradle-$GradleVersion-bin.zip"
    Write-Host "Descargando Gradle $GradleVersion desde la distribución oficial..." -ForegroundColor Yellow
    Invoke-WebRequest -Uri $url -OutFile $zip
    Expand-Archive -Path $zip -DestinationPath $ToolsDir -Force
}

# Verify Java is available.
if (-not (Get-Command java -ErrorAction SilentlyContinue)) {
    throw 'No encuentro Java. Instala un JDK 17 o superior y añádelo al PATH.'
}

Write-Host 'Compilando APK...' -ForegroundColor Yellow
& $GradleBat -p $PSScriptRoot :app:assembleDebug
if ($LASTEXITCODE -ne 0) {
    throw "Gradle terminó con código $LASTEXITCODE. Revisa el error anterior."
}

$apk = Join-Path $PSScriptRoot 'app\build\outputs\apk\debug\app-debug.apk'
Write-Host "APK creado: $apk" -ForegroundColor Green
