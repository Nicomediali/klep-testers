"""KLEP: bu personanın test hesabını KLEP_TEST_ACCOUNTS sırrından klep_hesap.json'a yazar ve
sabit cihaz kimliğini yazdırır. Persona personas.json'da "klep_account" taşıyorsa o hesabı kullanır
(ör. iOS'taki elif, Android'deki zeynep'in hesabını ve cihaz kimliğini paylaşır: sunucu aynı cihazı görür,
"yeni cihaz onayı" çıkmaz). Sır genel loga hiç yazılmaz. Çıktı: tek satır, cihaz kimliği (UUID)."""
import json, os, sys, uuid

persona = os.environ["PERSONA"]
try:
    personas = {p["id"]: p for p in json.load(open("personas.json", encoding="utf-8"))}
except Exception:
    personas = {}
account = personas.get(persona, {}).get("klep_account", persona)
raw = os.environ.get("KLEP_TEST_ACCOUNTS", "")
try:
    acc = json.loads(raw).get(account) if raw else None
except Exception:
    acc = None
if acc:
    with open("klep_hesap.json", "w", encoding="utf-8") as f:
        json.dump(acc, f, ensure_ascii=False)
print("KLEP test hesabı:", "hazır" if acc else "yok (agent kayıt ekranını inceleyecek)", file=sys.stderr)
print(uuid.uuid5(uuid.NAMESPACE_URL, "klep-agent-" + account))
