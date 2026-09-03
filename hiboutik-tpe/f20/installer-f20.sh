#!/usr/bin/env bash
# Feitian F20 : installe Firefox et ouvre Hiboutik dessus (Linux / Mac).
# Prerequis : adb installe (apt install adb / brew install android-platform-tools)
# et "Debogage USB" active sur le F20 (voir README-F20.md).
set -e
HIBOUTIK_URL="${HIBOUTIK_URL:-https://moncompte.hiboutik.com}"   # A MODIFIER
FF_VERSION="${FF_VERSION:-155.0}"
WORK="$(dirname "$0")/outils"; mkdir -p "$WORK"

command -v adb >/dev/null || { echo "adb introuvable : apt install adb (Linux) ou brew install android-platform-tools (Mac)"; exit 1; }

echo "Branchez le F20 en USB et acceptez 'Autoriser le debogage USB' sur son ecran."
adb start-server >/dev/null; adb wait-for-device
if adb devices | grep -q unauthorized; then echo "Autorisez le PC sur l'ecran du F20 puis relancez."; exit 1; fi

ABI="$(adb shell getprop ro.product.cpu.abi | tr -d '\r ')"
case "$ABI" in arm64-v8a) ARCH=arm64-v8a ;; *) ARCH=armeabi-v7a ;; esac
echo "F20 detecte, architecture : $ABI"

APK="$WORK/firefox-$FF_VERSION-$ARCH.apk"
[ -f "$APK" ] || curl -L -o "$APK" "https://ftp.mozilla.org/pub/fenix/releases/$FF_VERSION/android/fenix-$FF_VERSION-android-$ARCH/fenix-$FF_VERSION.multi.android-$ARCH.apk"
echo "Installation sur le F20..."; adb install -r "$APK"
adb shell am start -a android.intent.action.VIEW -d "$HIBOUTIK_URL" -p org.mozilla.firefox >/dev/null
echo "OK : Hiboutik est ouvert dans Firefox sur le F20."
echo "Sur le F20 : menu (3 points) > 'Ajouter a l'ecran d'accueil' pour l'icone Hiboutik."
