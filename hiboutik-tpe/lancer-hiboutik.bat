@echo off
REM ============================================================
REM  Lance Hiboutik en plein ecran (mode kiosque) avec le TPE.
REM  1) Verifie que HibouLink tourne (c'est lui qui parle au TPE)
REM  2) Ouvre Chrome (ou Edge) en kiosque sur votre caisse Hiboutik
REM ------------------------------------------------------------
REM  A MODIFIER : remplacez "moncompte" par le nom de votre compte
REM ============================================================
set "HIBOUTIK_URL=https://moncompte.hiboutik.com"

REM --- 1) HibouLink (port 40009) ---------------------------------
curl -s -o nul http://127.0.0.1:40009/config/ 2>nul
if errorlevel 1 (
    echo HibouLink ne repond pas, tentative de lancement...
    if exist "%LOCALAPPDATA%\Programs\HibouLink\HibouLink.exe" (
        start "" "%LOCALAPPDATA%\Programs\HibouLink\HibouLink.exe"
    ) else if exist "%ProgramFiles%\HibouLink\HibouLink.exe" (
        start "" "%ProgramFiles%\HibouLink\HibouLink.exe"
    ) else (
        echo HibouLink introuvable : installez-le depuis Parametres / Impression / HibouLink dans Hiboutik.
    )
    timeout /t 5 /nobreak >nul
)

REM --- 2) Navigateur en kiosque ----------------------------------
set "CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe"
if not exist "%CHROME%" set "CHROME=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"

if exist "%CHROME%" (
    start "" "%CHROME%" --kiosk --no-first-run --disable-session-crashed-bubble --disable-infobars --user-data-dir="%LOCALAPPDATA%\HiboutikKiosk" "%HIBOUTIK_URL%"
) else (
    echo Chrome/Edge introuvable, ouverture dans le navigateur par defaut.
    start "" "%HIBOUTIK_URL%"
)
