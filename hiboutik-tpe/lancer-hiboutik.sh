#!/usr/bin/env bash
# Lance Hiboutik en mode kiosque sur Linux (PC ou Raspberry Pi).
# A MODIFIER : remplacez "moncompte" par le nom de votre compte.
HIBOUTIK_URL="${HIBOUTIK_URL:-https://moncompte.hiboutik.com}"

# 1) HibouLink (port 40009) : c'est lui qui envoie les montants au TPE
if ! curl -s -o /dev/null http://127.0.0.1:40009/config/; then
  echo "HibouLink ne repond pas, tentative de lancement..."
  for bin in "$HOME/hiboulink/hiboulink" /opt/hiboulink/hiboulink; do
    if [ -x "$bin" ]; then nohup "$bin" >/dev/null 2>&1 & break; fi
  done
  sleep 5
fi

# 2) Navigateur en kiosque
for b in chromium chromium-browser google-chrome google-chrome-stable; do
  if command -v "$b" >/dev/null 2>&1; then
    exec "$b" --kiosk --no-first-run --disable-session-crashed-bubble --disable-infobars \
      --user-data-dir="$HOME/.hiboutik-kiosk" "$HIBOUTIK_URL"
  fi
done
echo "Chromium/Chrome introuvable" >&2
xdg-open "$HIBOUTIK_URL"
