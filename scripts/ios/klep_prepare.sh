#!/usr/bin/env bash
# KLEP (iOS): uygulama kurulduktan sonra, ilk açılıştan önce çalışır (scripts/ios/run_agent.sh çağırır).
# Test hesabını klep_hesap.json'a yazar ve kurulum kimliğini (klep_device_id) personaya göre sabitler.
# Uygulama kimliği Prefs.suite (group.com.klepapp.ios) içinde tutuyor; imzasız simülatör derlemesinde bu
# grup kapsayıcısı olmayabilir, o yüzden hem grup kapsayıcısına hem uygulamanın kendi tercihlerine yazılır.
set -uo pipefail
[ "${APP_ID:-}" = com.klepapp.ios ] || exit 0
DEV=$(python3 scripts/klep_account.py) || exit 3
G=group.com.klepapp.ios
for dir in "$(xcrun simctl get_app_container "$UDID" "$APP_ID" "$G" 2>/dev/null)" \
           "$(xcrun simctl get_app_container "$UDID" "$APP_ID" data 2>/dev/null)"; do
  [ -n "$dir" ] && [ -d "$dir" ] || continue
  mkdir -p "$dir/Library/Preferences"
  plutil -create xml1 "$dir/Library/Preferences/$G.plist" 2>/dev/null || true
  plutil -replace klep_device_id -string "$DEV" "$dir/Library/Preferences/$G.plist" && echo "KLEP cihaz kimliği yazıldı"
done
xcrun simctl spawn "$UDID" defaults write "$G" klep_device_id -string "$DEV" 2>/dev/null || true
