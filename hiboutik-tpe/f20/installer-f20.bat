@echo off
setlocal EnableDelayedExpansion
REM ============================================================
REM  Feitian F20 : installe Firefox et ouvre Hiboutik dessus.
REM  Prerequis sur le F20 : "Debogage USB" active (voir README-F20.md)
REM  A MODIFIER : remplacez "moncompte" par le nom de votre compte
REM ============================================================
set "HIBOUTIK_URL=https://moncompte.hiboutik.com"
set "FF_VERSION=155.0"
set "WORK=%~dp0outils"
if not exist "%WORK%" mkdir "%WORK%"

REM --- 1) ADB (outil Android officiel de Google) -----------------
set "ADB=adb"
where adb >nul 2>&1
if errorlevel 1 (
    set "ADB=%WORK%\platform-tools\adb.exe"
    if not exist "!ADB!" (
        echo Telechargement de ADB...
        curl -L -o "%WORK%\platform-tools.zip" https://dl.google.com/android/repository/platform-tools-latest-windows.zip || goto :err
        powershell -NoProfile -Command "Expand-Archive -Force '%WORK%\platform-tools.zip' '%WORK%'" || goto :err
    )
)

REM --- 2) Attente du F20 ------------------------------------------
echo.
echo Branchez le F20 en USB. Si le F20 affiche "Autoriser le debogage USB", cochez "Toujours autoriser" puis OK.
"%ADB%" start-server >nul 2>&1
"%ADB%" wait-for-device
for /f "skip=1 tokens=1,2" %%a in ('"%ADB%" devices') do (
    if "%%b"=="unauthorized" (
        echo Le F20 est branche mais n'a pas autorise le PC : validez la fenetre sur l'ecran du F20 et relancez.
        goto :err
    )
)
for /f "delims=" %%a in ('"%ADB%" shell getprop ro.product.cpu.abi') do set "ABI=%%a"
set "ABI=%ABI: =%"
echo F20 detecte, architecture : %ABI%

REM --- 3) Firefox (APK officiel Mozilla) ---------------------------
if "%ABI%"=="arm64-v8a" (set "ARCH=arm64-v8a") else (set "ARCH=armeabi-v7a")
set "APK=%WORK%\firefox-%FF_VERSION%-%ARCH%.apk"
if not exist "%APK%" (
    echo Telechargement de Firefox %FF_VERSION% %ARCH%...
    curl -L -o "%APK%" "https://ftp.mozilla.org/pub/fenix/releases/%FF_VERSION%/android/fenix-%FF_VERSION%-android-%ARCH%/fenix-%FF_VERSION%.multi.android-%ARCH%.apk" || goto :err
)
echo Installation sur le F20 (1 a 2 minutes)...
"%ADB%" install -r "%APK%" || goto :err

REM --- 4) Ouverture de Hiboutik ------------------------------------
"%ADB%" shell am start -a android.intent.action.VIEW -d "%HIBOUTIK_URL%" -p org.mozilla.firefox >nul
echo.
echo OK : Hiboutik est ouvert dans Firefox sur le F20.
echo Sur le F20 : menu (3 points) ^> "Ajouter a l'ecran d'accueil" pour avoir l'icone Hiboutik.
pause
exit /b 0

:err
echo.
echo ECHEC : voir le message ci-dessus (cable USB, debogage USB, connexion internet).
pause
exit /b 1
