# MrClean v2.0.11

Bu sürümle MrClean oyun oturumlarınızı kaydedip karşılaştırabiliyor, gecikmeye yol açan sürücüyü gösteriyor, işlemcinizin yük altında yavaşlayıp yavaşlamadığını ölçüyor. Güncellemeler artık imzalı: değiştirilmiş bir dosya kurulmaz.

## Yeni: Oyun Oturumları (Araçlar > Ölçüm ve Test)
- **Oyun kaydedicisi:** programdan kurulur, seçtiğiniz oyunlar açıkken arka planda kayıt alır. MrClean'in açık olması gerekmez. İstemezseniz aynı yerden kaldırılır.
- Her oturumda ortalama FPS, %1 ve %0,1 low, sıcaklıklar, kullanım ve en uzun takılmalar görünür. Takılma anında işlemci ve ekran kartının ne yaptığı da yazar.
- **Önce / sonra karşılaştırma:** bir ayarın fark yaratıp yaratmadığını en az 3 + 3 oturumla karşılaştırır. Fark, oturumlar arasındaki olağan oynamadan büyük değilse bunu söyler.
- Alt-tab ile arka planda geçen süre hesaba katılmaz.
- PresentMon, CapFrameX ve FrameView CSV dosyaları içe aktarılabilir.
- Gereken yardımcı programlar (RTSS, Core Temp) aynı pencereden kurulabilir; isterseniz Windows ile başlatılır.
- AMD ve Intel ekran kartlarında denenmedi; watt ve kısıtlama nedeni yalnız NVIDIA'da gösterilir.

## Yeni: ölçüm araçları
- **DPC / ISR Gecikmesi:** ses çıtırtısı ve anlık takılmalara yol açabilen sürücüleri adıyla gösterir. İlgili bir MrClean ayarı uyguladıysanız "Geri al ve yeniden ölç" diyebilirsiniz.
- **İşlemci Yük Testi:** 60 saniyelik yükte işlemcinin yavaşlayıp yavaşlamadığını, yavaşlıyorsa nedeninin ısı mı güç sınırı mı olduğunu söyler.

## Donanım
- **Genel Bakış'ta Donanım ayarları kartı:** bellek, ekran kartı, ekran, diskler, BIOS ve sürücü denetimleri 8 kutucukta.
- **Donanım Detayı yenilendi:** İşlemci bölümü (çekirdek şeması, önbellek, güç planı sınırları), disk sağlığı, TRIM ve ekran yenileme hızını düzeltme. Yenileme hızı değişikliği onaylanmazsa 15 saniye sonra geri döner.
- NVMe disklerin çalışma saati, hataları ve aşınması diskin kendi kaydından okunur.

## Ağ Kalite Testi
- Wi-Fi'de sinyal gücü, bant ve kanal gösterilir; öneriler buna göre verilir. Konum izni gerekmez.
- Kablolu ve Wi-Fi testlerinin geçmişi ayrı tutulur. Türü bilinmeyen eski kayıtlar ilk yeni testte silinir.
- **Düzeltme:** Wi-Fi sonucuna göre modeme hız sınırı girmek önerilebiliyordu; bu, kablolu cihazları da yavaşlatırdı. Böyle bir sınır girdiyseniz modeminizden kaldırın.

## Başlangıç
- Kapatılınca sorun çıkarabilecek bilinen programlar rozetle gösterilir: hile koruması, güvenlik, ses, dokunmatik yüzey. Hiçbiri kilitlenmez.

## Tanı Raporu
- Masaüstüne artık yalnız "Masaüstüne kaydet" derseniz dosya yazar.
- Önceki taramayla karşılaştırır: yeni, süren ve giderilen sorunlar ayrı görünür.

## Düzeltme: AMD yonga seti aracı
- EXE sürümünde Windows 11, eski bir Windows olarak algılanıyordu. "Sürücüleri Doğrudan Kur", pakette Windows 11 klasörü varken öbür klasördeki sürücüleri seçebiliyordu. Artık sürüm doğru okunur.

## İmzalı güncelleme
- Program, bu sürümden sonraki güncellemeleri kurmadan önce MrClean imzasını ve SHA256 özetini doğrular. Biri uymazsa kurmaz ve nedenini yazar.

## Kurulum / güncelleme
- v2.0.10 ve öncesi kullanıcıları: sol menüdeki **Program Güncelle**'ye ya da durum çubuğundaki "Yeni sürüm" bildirimine tıklayın.
- Yeni kurulum: `TemizlikAsistani.exe`'yi indirin, `SHA256SUMS.txt` ile doğrulayın, çalıştırın (yönetici izni ister).
- EXE'de Windows kod imzası olmadığı için SmartScreen uyarısı çıkabilir: Ek bilgi > Yine de çalıştır. Yukarıdaki güncelleme imzası bundan ayrıdır.
