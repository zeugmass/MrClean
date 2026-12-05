# MrClean v2.0.8

Bu sürümle, programı güncellediğinizde sizi etkileyen değişiklikler tek bir pencerede gösterilir. Tweaks listesi de daha hızlı yükleniyor.

## Yeni: Güncelleme sonrası "Bu sürümde sizi etkileyen değişiklikler" penceresi
- Program güncellendikten sonraki ilk açılışta görünür. Yalnız sizin uyguladığınız ayarlarla ilgili değişiklikleri listeler; uygulamadığınız ayarlar listelenmez.
- Bölümler:
  - **Kendiliğinden düzeltildi:** MrClean'in kendi onardığı şeyler.
  - **Yeniden uygulamanız gerekiyor:** düzeltilen hali ancak yeniden uygulanınca geçerli olan tweak'ler. "Yeniden uygula" ve "Hepsini yeniden uygula" düğmeleri var; yeniden başlatma gerekirse sonunda bir kez sorulur.
  - **Bilgi:** sizin bir şey yapmanız gerekmeyen değişiklikler.
  - **Etkin görünmeyen diğer ayarlar:** önceki Ayar Denetimi listesi.
- Gösterilecek bir şey yoksa pencere açılmaz. Eskiden güncellemeden sonra çıkan ayrı Ayar Denetimi ve onarım iletilerinin yerini alır.

## İyileştirmeler
- **Tweaks listesi daha hızlı yükleniyor.** Bu Windows'ta olmayan servislerin denetimi hızlandı ve her satırın uyumluluğu artık bir kez hesaplanıyor. Geliştiricinin bilgisayarında liste yaklaşık 4,3 saniye yerine 1,7–2 saniyede hazır. Araç ipuçları ilk gösterildiklerinde oluşturuluyor. Uygulama, geri alma ve durum denetimi değişmedi.
- İşlem kaydına açılış ve Tweaks listesi süreleri yazılıyor (`[BOOT]`, `[ÖLÇÜM]` satırları). Yavaş açılış bildirirken bu satırları paylaşabilirsiniz.

## Kurulum / güncelleme
- v2.0.7 ve öncesi kullanıcıları: sol menüdeki **Program Güncelle**'ye ya da durum çubuğundaki "Yeni sürüm" bildirimine tıklayın.
- Yeni kurulum: `TemizlikAsistani.exe`'yi indirin, `SHA256SUMS.txt` ile doğrulayın, çalıştırın (yönetici izni ister).
- EXE imzasız olduğu için SmartScreen uyarısı çıkabilir: Ek bilgi > Yine de çalıştır.
