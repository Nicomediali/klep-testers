#!/usr/bin/env bash
# KLEP'e özgü hazırlık, uygulama kurulduktan sonra ve ilk açılıştan önce çalışır (run_agent.sh çağırır).
# 1) KLEP_TEST_ACCOUNTS sırrından (JSON: {"<persona>": {"email": "...", "password": "...", "role": "..."}})
#    yalnız bu personanın hesabını klep_hesap.json'a yazar. Sır genel loga hiç yazılmaz.
# 2) Uygulamanın kurulum kimliğini (klep_fcm_local_v23 / device_id) personaya göre sabitler:
#    her çalıştırmada yeni emülatör açılsa da sunucu aynı cihazı görür, "yeni cihaz onayı" çıkmaz.
set -uo pipefail
[ "${APP_ID:-}" = com.klepapp.android ] || exit 0
DEV=$(python3 scripts/klep_account.py) || exit 3
adb root >/dev/null 2>&1; sleep 3; adb wait-for-device
D=/data/data/$APP_ID
U=$(adb shell stat -c %u "$D" | tr -d '\r')
TMP=$(mktemp)
printf "<?xml version='1.0' encoding='utf-8' standalone='yes' ?>\n<map>\n    <string name=\"device_id\">%s</string>\n</map>\n" "$DEV" > "$TMP"
adb shell mkdir -p "$D/shared_prefs"
adb push "$TMP" "$D/shared_prefs/klep_fcm_local_v23.xml" >/dev/null
adb shell "chown -R $U:$U $D/shared_prefs && chmod 771 $D/shared_prefs && chmod 660 $D/shared_prefs/klep_fcm_local_v23.xml && restorecon -R $D/shared_prefs" \
  && echo "KLEP cihaz kimliği sabitlendi" || echo "KLEP cihaz kimliği yazılamadı: yeni cihaz onayı çıkabilir"
rm -f "$TMP"
