"""KLEP: bu personanın test hesabını KLEP_TEST_ACCOUNTS sırrından klep_hesap.json'a yazar ve
sabit cihaz kimliğini yazdırır. Persona personas.json'da "klep_account" taşıyorsa o hesabı kullanır
(ör. iOS'taki elif, Android'deki zeynep'in hesabını ve cihaz kimliğini paylaşır: sunucu aynı cihazı görür,
"yeni cihaz onayı" çıkmaz). Sır genel loga hiç yazılmaz. Çıktı: tek satır, cihaz kimliği (UUID)."""
import json, os, sys, uuid, urllib.request

SUPA = "https://cmgxjjemuklwzrjzukby.supabase.co"
KEY = "sb_publishable_O6dH9_f0sqVjrNEetoD0-w_XJ93GnMR"  # uygulamadaki herkese açık anahtar (KlepAPI.swift)


def _post(path, body, token=None):
    req = urllib.request.Request(SUPA + path, json.dumps(body).encode(), method="POST",
                                 headers={"apikey": KEY, "Content-Type": "application/json",
                                          "Authorization": "Bearer " + (token or KEY)})
    with urllib.request.urlopen(req, timeout=20) as r:
        txt = r.read().decode() or "null"
    return json.loads(txt)


def ensure_role(acc, name, grade):
    """Panelden açılan hesapta rol kaydı yok ("Hesap türü henüz oluşturulmamış"). Uygulamanın kayıt
    akışındaki RPC'yi (klep_register_role_v17) bir kez çağırır; rol varsa dokunmaz."""
    tok = _post("/auth/v1/token?grant_type=password", {"email": acc["email"], "password": acc["password"]})["access_token"]
    cur = _post("/rest/v1/rpc/klep_account_role_v17", {}, tok)
    cur = cur[0] if isinstance(cur, list) and cur else (cur or {})
    if (cur.get("role") or "") == "":
        role = acc.get("role", "student")
        try:
            _post("/rest/v1/rpc/klep_register_role_v17",
                  {"p_role": role, "p_grade": grade if role == "student" else None, "p_name": name}, tok)
        except Exception:
            pass  # aynı anda başka bir tur kaydetmiş olabilir: aşağıda yeniden kontrol edilir
        cur = _post("/rest/v1/rpc/klep_account_role_v17", {}, tok)
        cur = cur[0] if isinstance(cur, list) and cur else (cur or {})
        if (cur.get("role") or "") != role:
            raise RuntimeError("rol kaydı oluşmadı")
        return "oluşturuldu (" + role + ")"
    return "zaten var (" + cur.get("role") + ")"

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
    try:
        pd = personas.get(account) or personas.get(persona, {})
        print("KLEP rol kaydı:", ensure_role(acc, pd.get("name", account.capitalize()).split()[0], int(pd.get("grade", 6))), file=sys.stderr)
    except Exception as e:
        print("KLEP giriş ön kontrolü BAŞARISIZ:", type(e).__name__, getattr(e, "code", ""),
              "-> ajan çalıştırılmıyor (Claude kullanımı harcanmasın)", file=sys.stderr)
        sys.exit(3)
print("KLEP test hesabı:", "hazır" if acc else "yok (agent kayıt ekranını inceleyecek)", file=sys.stderr)
print(uuid.uuid5(uuid.NAMESPACE_URL, "klep-agent-" + account))
