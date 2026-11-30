# MrClean v2.0.7

Bu sürüm bir sorun olduğunda nedenini bulmaya yarayan **Tanı Raporu**'nu ve Microsoft Edge'i tamamen kaldıran yeni bir tweak'i ekliyor. Masaüstü kısayolunun eski sürümü açması, tek tek geri almada yeniden başlatma sorulmaması ve pano geçmişi geri alındıktan sonra Win+V'nin çalışmaması düzeltildi.

## Yeni: Tanı Raporu (Araçlar > Sistem ve Geçmiş)
- Bir sorun yaşadığınızda sorun türünü seçin: **Açılış / siyah ekran**, **Kopyala-yapıştır / ekran alıntısı** ya da **Diğer**. Ses, ağ ve oyun türleri sonraki sürümlerde gelecek.
- Tarama yalnız okur, hiçbir ayarı değiştirmez. Baktıkları: sistem bilgisi, uyguladığınız tweak'ler (tarihleriyle) ve şu an etkin olmayanlar, son 14 günün Windows olayları (beklenmeyen kapanma, mavi ekran, ekran kartı sürücüsü çökmesi, donanım hatası, Update hatası, program çökmesi) ve seçilen soruna özel denetimler.
- Belirtiyle ilgili olabilecek uygulanmış tweak'ler gerekçesi ve uygulandığı tarihle listelenir. Sorunun başladığı tarihi girerseniz "sorun başlamadan N gün önce uygulandı" yazar. **Bu tweak'i geri al** düğmesi normal Geri Al gibi çalışır.
- Rapor masaüstüne `MrClean_Tani_<tarih>.zip` olarak kaydedilir. Kullanıcı adı, bilgisayar adı, IP ve e-posta adresleri maskelenir. Hiçbir şey otomatik gönderilmez; dosyayı paylaşmak size kalmış.

## Yeni tweak: Microsoft Edge'i Tamamen Kaldır (Verileriyle)
- Windows AI > Tarayıcılar altında, risk düzeyi Yüksek, hiçbir profilde otomatik açılmaz.
- Edge'i kendi kaldırıcısıyla kaldırır; ardından yer imleri, kayıtlı şifreler, geçmiş, profil klasörleri, kısayollar ve kayıt defteri anahtarları silinir. Edge'in yeniden kurulmasını engelleyen Edge Update ilkesi yazılır.
- **Yer imleri ve şifreler kalıcı olarak silinir.** Saklamak istiyorsanız önce Edge'den dışa aktarın.
- WebView2 ve Edge Update korunur: Widgets, Office, Teams gibi WebView2 kullanan uygulamalar çalışmaya devam eder.
- Windows kaldırmayı reddederse hiçbir şey silinmez ve nedeni işlem kaydına yazılır. Yalnız Avrupa Ekonomik Alanı bölgesindeki bir bilgisayarda denendi; başka bölgelerde Windows reddedebilir.
- Yeniden kurulum ilkesi Microsoft belgesine göre etki alanına bağlı bilgisayarlar içindir; ev bilgisayarında Windows Update Edge'i yeniden kurabilir.
- Geri al Edge'i winget ile yeniden kurar (internet gerekir); silinen yer imleri ve şifreler geri gelmez.

## Düzeltmeler
- **Masaüstü kısayolu eski sürümü açıyordu.** "Onay sormadan başlat" açıkken, program bir sürüm EXE ile, sonra `Baslat.cmd` ile açıldıysa masaüstü kısayolu Program Files'taki eski EXE'yi açmaya devam ediyordu. Artık kısayol her zaman en son açtığınız dosyayı açar ve eski kopya silinir.
- **Tek tek geri almada yeniden başlatma sorulmuyordu.** Araçlar > Aktivite geçmişi ve Tanı Raporu'ndan geri alınan tweak yeniden başlatma ya da Gezgin'in yeniden başlatılmasını gerektiriyorsa artık Tweaks sekmesindeki gibi sorulur.
- **"Pano Geçmişini (Win+V) Kapat" geri alındıktan sonra Win+V çalışmıyordu.** Windows Gezgini Win+V kısayolunu yalnız açılırken kaydediyor; Ayarlar'daki pano geçmişi anahtarı da pano servisi yeniden başlayana kadar gri kalıyordu. Tweak artık uygulama ve geri almada pano servisini yeniden başlatır (o anda panodaki içerik silinir) ve Gezgin'in yeniden başlatılmasını ister.

## Kurulum / güncelleme
- v2.0.6 ve öncesi kullanıcıları: sol menüdeki **Program Güncelle**'ye ya da durum çubuğundaki "Yeni sürüm" bildirimine tıklayın.
- Yeni kurulum: `TemizlikAsistani.exe`'yi indirin, `SHA256SUMS.txt` ile doğrulayın, çalıştırın (yönetici izni ister).
- EXE imzasız olduğu için SmartScreen uyarısı çıkabilir: Ek bilgi > Yine de çalıştır.
