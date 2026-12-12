# MrClean v2.0.10

Bu sürümle MrClean donanımınızın ayarlarını denetliyor. Bellek hızı, bellek kanalı, ekran kartı yuvası, Resizable BAR ve ekran yenileme hızı okunur. Hiçbir ayar değiştirilmez: sorun varsa ne olduğu ve BIOS'ta ya da Windows'ta nereden düzeltileceği yazar.

## Yeni: Donanım ayarı denetimi
- **Donanım Detayı** penceresinin en üstünde **Ayar denetimi** kartı var. Her satırda ölçülen değer ve verinin nereden okunduğu görünür.
- Denetlenenler:
  - **Bellek hızı:** bellek, kitin hızının altında mı çalışıyor? Kit hızı parça kodundan da okunur; böylece XMP / EXPO profilinin kapalı olduğu anlaşılabilir. Dizüstü bilgisayarlarda ve bellek hızını kilitleyen Intel yonga setlerinde bu satır yalnız bilgi verir.
  - **Bellek kanalı:** tek modül, bütün modüllerin aynı kanalda olması (tek kanal), önerilen yuvalar ve farklı kitlerin karışık takılması.
  - **Ekran kartı yuvası:** kart, desteklediğinden daha az PCIe hattıyla mı çalışıyor (ör. x16 kart x4 yuvada)?
  - **Resizable BAR:** NVIDIA GeForce RTX 30 ve sonrası kartlarda açık mı?
  - **Ekran:** desteklenen en yüksek yenileme hızında mı, hangi kabloyla (HDMI / DisplayPort) bağlı, monitör ekran kartı yerine anakarttaki çıkışa mı takılı?
  - **Intel 13. / 14. nesil masaüstü işlemciler:** BIOS'taki mikro kod, Intel'in kararsızlık düzeltmesini (0x12B ve sonrası) içeriyor mu?
  - **BIOS ve ekran kartı sürücüsünün tarihi ve yaşı.**
- **Genel Bakış:** bir uyarı varsa öneriler kartında görünür (en çok iki satır). Satıra tıklayınca Donanım Detayı açılır.
- Denetim yönetici izni gerektirmez; Genel Bakış yüklenirken arka planda yapılır.

## Tanı Raporu
- Rapora **Donanım ayarları** bölümü eklendi. Uyarılar sonuç ekranında kart olarak görünür. Uyarı yoksa tek bir yeşil kart çıkar: "Donanım ayarları: N denetim, sorun yok".
- Son 14 günün disk (7 / 51 / 153) ve NTFS (55 / 98) hata kayıtları da okunur. "Sorun yok" satırı artık bunları da sayar.
- Windows Bellek Tanılama'nın son sonucu (son 180 gün) rapora eklenir. Test hata bulduysa uyarı olarak gösterilir.

## Kurulum / güncelleme
- v2.0.9 ve öncesi kullanıcıları: sol menüdeki **Program Güncelle**'ye ya da durum çubuğundaki "Yeni sürüm" bildirimine tıklayın.
- Yeni kurulum: `TemizlikAsistani.exe`'yi indirin, `SHA256SUMS.txt` ile doğrulayın, çalıştırın (yönetici izni ister).
- EXE imzasız olduğu için SmartScreen uyarısı çıkabilir: Ek bilgi > Yine de çalıştır.
