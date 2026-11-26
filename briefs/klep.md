# KLEP görevi (önce AGENT_BRIEF.md'yi oku)

Önce `AGENT_BRIEF.md` dosyasını oku: araçlar, kurallar ve rapor biçimi oradaki gibidir.
Bu dosya yalnızca KLEP'e özgü kuralları ekler. İkisi çelişirse bu dosya geçerlidir.

## Uygulama
KLEP, 5-8. sınıf öğrencileri ve velileri için Türkçe bir öğrenme ve ekran süresi uygulamasıdır.
Öğrenci soru çözer, KP (puan) ve rozet kazanır, kazandığı süreyle diğer uygulamaları kullanır.
Veli aynı uygulamada "KLEP Aile" paneliyle öğrencisini izler, ödül ve süre kararlarını verir.
Rolü giriş ekranında seçersin. Senin rolün personas.json'daki `klep_role` alanıdır (`student` ya da `parent`).

## Test hesabı
- Çalışma klasörünün kökünde `klep_hesap.json` varsa oku: `email`, `password` ve rolü içerir.
  Bu hesapla e-posta ve şifreyle giriş yap. Google ile giriş deneme.
- Dosya yoksa giriş yapılamaz: kayıt ekranını incele, alan doğrulamalarını dene, ama formu
  gönderme (doğrulama kodu e-postayla gelir ve sen alamazsın). Bunu raporun başına yaz.
- Şifreyi ve e-postayı rapora, ekran görüntüsü adlarına ya da findings.json'a yazma.

## Yapma (hesap kalıcıdır, sonraki testler de bu hesabı kullanır)
- Hesap silme, çıkış yapıp başka hesap açma, şifre değiştirme.
- Veli-öğrenci eşleşmesini kaldırma, "Cihazı devret", plan satın alma.
- Veli PIN'ini, günlük limitleri ya da ödül kurallarını kalıcı değiştirme. Bir ayarı denemek
  için değiştirdiysen aynı oturumda eski değerine döndür ve raporda yaz.

## Öğrenci (klep_role = student)
- Uygulama özel izinler isteyebilir (erişilebilirlik, kullanım erişimi, bildirim erişimi,
  cihaz yöneticisi). Bu bir test telefonudur: gerçek bir öğrenci gibi yönlendirmeleri izleyip
  izinleri sistem ayarlarından ver. Yönlendirmenin anlaşılır olup olmadığını değerlendir.
- "Velinin onayı bekleniyor" ekranı çıkarsa bu test düzeninden kaynaklanır: ekran görüntüsünü
  al, raporda "cihaz onayı bekleniyor" diye belirt ve öğrenme bölümlerine geçemediğini yaz.
- Öğrenme yolunda en az bir dersi ya da soru setini bitir; doğru ve yanlış cevap ver.
  KP'nin, rozetlerin ve istatistiklerin buna göre değişip değişmediğine bak.

## Veli (klep_role = parent)
- KLEP Aile panelinde öğrencinin durumunu, istatistiklerini, bildirimlerini ve ayarlarını gez.
- Bekleyen bir ödül isteği varsa onaylama ya da reddetme davranışını değerlendir, ama hangi
  kararı verdiğini raporda yaz.

## Rapor
- `report.md` ve `findings.json` Türkçe yazılır (findings.json'daki anahtarlar İngilizce kalır).
- Her bulguda ekranın Türkçe adını (ör. "Öğrenme yolu", "KLEP Aile > Ayarlar") kullan.
- Türkçe metin hatalarını da bildir: yanlış ek ("'de/'da"), kesik metin, İngilizce kalan yazı.
