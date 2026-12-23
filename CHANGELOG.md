# Değişiklik günlüğü

Her sürümün indirme dosyaları: [Releases](https://github.com/zeugmass/MrClean/releases).

## v2.0.13 (2026-12-23)

Bu sürüm hata düzeltmelerine ağırlık verir; Başlat aramasının bellek kullanımını azaltan yeni bir ayar da ekler.

### Yeni
- Winget sayfasında Everything (hızlı dosya arama) var.
- Yeni ayar: "Başlat Aramasında Gizli Tarayıcıyı Kapat (WebView2)" (Kişiselleştirme > Arama). Ölçülen bilgisayarda aramanın belleği 310 MB'tan 180 MB'a düştü. Yeniden başlatma ister; Microsoft'un belgelemediği bir ayardır.
- Oyun Oturumları penceresi, kayıtların diskte ne kadar yer tuttuğunu ve silinmeyi bekleyen geçici dosyayı gösterir.

### Düzeltmeler
- Donanım Detayı ve Bellek Testi, LPDDR4 ve daha eski LPDDR belleklerin türünü doğru gösterir. Eskiden LPDDR4 boş, LPDDR3 "DDR5" görünüyordu.
- Türkçe Windows'ta büyük "I" / "İ" ile küçük "i" artık eşleşir: tweak, aktivite ve kilitlenme aramaları, HIFIMAN ve Sennheiser IE kulaklıkların bulunması, oyun dosyalarının tanınması.
- Otomatik Ses, kulaklık modelini daha doğru seçer: "Arctis 7" artık "Nova Pro" ile eşleşmez, G933 gibi kulaklıklar hoparlör sanılmaz. Daha önce kurduysanız penceredeki modeli denetleyin.
- Otomatik Ses penceresinde Mikrofon Testi, kaydedilmemiş aygıt ve model seçimlerini artık silmez. Oyun kapandığı halde ses "Oyun" modunda takılı kalmaz.
- Winget listesinden silinen hazır uygulama, program yeniden açılınca geri gelmez.
- Oyun kaydedicisi büyük ham kare dosyasını, oturum özeti yazılınca hemen siler (eskiden sonraki oturuma kadar dururdu). Kurulu kaydedici, Oyun Oturumları penceresindeki **Güncelle** ile yenilenir.
- Oyun Oturumları'nda iki saatlik oturum "1 sa 60 dk" yerine "2 sa 0 dk" yazar.
- "Xbox Game DVR Kapat" ayarının üç parçası da denetlenir. Eskiden biri yeniden açılsa da "etkin" görünebiliyordu. Geri alınınca arka plan kaydını artık açmaz.
- Güncelleme inerken ve geri bildirim gönderilirken pencere donmaz; sunucu yanıt vermezse 30 saniye sonra hata gösterilir.

## v2.0.12 (2026-12-22)

Bu sürümde RAM'inizin gecikmesini ve hızını ölçen Bellek Testi var; Winget toplu güncellemesinin paket atlaması da düzeltildi.

### Yeni: Bellek Testi (Araçlar > Ölçüm ve Test)
- RAM gecikmesini, okuma / yazma / kopyalama hızını ve işlemci önbelleklerinin gecikmesini ölçer; sonucu önceki ölçümle karşılaştırır. Hiçbir ayarı değiştirmez.

### Düzeltmeler
- Winget toplu güncellemesi, listede sütun arası tek boşluk kalan paketleri atlıyordu; tek güncelleme varken "hepsi güncel" diyebiliyordu. Artık bütün paketler okunur.
- Genel Bakış'taki "N paket güncellemesi var" sayısı Winget güncelleme / kurulum / kaldırma bitince yenilenir. Eskiden güncellemeden sonra da eski sayı görünüyordu.
- Öneri satırlarındaki "az önce" gibi süreler Genel Bakış'a dönünce yeniden hesaplanır.

### Kurulum ve lisans
- MrClean artık PowerShell'de tek komutla kurulabilir. Komut, kurmadan önce imzayı ve SHA256 özetini doğrular; ayrıntısı proje sayfasında.
- MrClean artık GPL-3.0 lisanslı açık kaynak bir programdır.

## v2.0.11 (2026-12-20)

Bu sürümle MrClean oyun oturumlarınızı kaydedip karşılaştırabiliyor, gecikmeye yol açan sürücüyü gösteriyor, işlemcinizin yük altında yavaşlayıp yavaşlamadığını ölçüyor. Güncellemeler artık imzalı: değiştirilmiş bir dosya kurulmaz.

### Yeni: Oyun Oturumları (Araçlar > Ölçüm ve Test)
- **Oyun kaydedicisi:** programdan kurulur, seçtiğiniz oyunlar açıkken arka planda kayıt alır. MrClean'in açık olması gerekmez. İstemezseniz aynı yerden kaldırılır.
- Her oturumda ortalama FPS, %1 ve %0,1 low, sıcaklıklar, kullanım ve en uzun takılmalar görünür. Takılma anında işlemci ve ekran kartının ne yaptığı da yazar.
- **Önce / sonra karşılaştırma:** bir ayarın fark yaratıp yaratmadığını en az 3 + 3 oturumla karşılaştırır. Fark, oturumlar arasındaki olağan oynamadan büyük değilse bunu söyler.
- Alt-tab ile arka planda geçen süre hesaba katılmaz.
- PresentMon, CapFrameX ve FrameView CSV dosyaları içe aktarılabilir.
- Gereken yardımcı programlar (RTSS, Core Temp) aynı pencereden kurulabilir; isterseniz Windows ile başlatılır.
- AMD ve Intel ekran kartlarında denenmedi; watt ve kısıtlama nedeni yalnız NVIDIA'da gösterilir.

### Yeni: ölçüm araçları
- **DPC / ISR Gecikmesi:** ses çıtırtısı ve anlık takılmalara yol açabilen sürücüleri adıyla gösterir. İlgili bir MrClean ayarı uyguladıysanız "Geri al ve yeniden ölç" diyebilirsiniz.
- **İşlemci Yük Testi:** 60 saniyelik yükte işlemcinin yavaşlayıp yavaşlamadığını, yavaşlıyorsa nedeninin ısı mı güç sınırı mı olduğunu söyler.

### Donanım
- **Genel Bakış'ta Donanım ayarları kartı:** bellek, ekran kartı, ekran, diskler, BIOS ve sürücü denetimleri 8 kutucukta.
- **Donanım Detayı yenilendi:** İşlemci bölümü (çekirdek şeması, önbellek, güç planı sınırları), disk sağlığı, TRIM ve ekran yenileme hızını düzeltme. Yenileme hızı değişikliği onaylanmazsa 15 saniye sonra geri döner.
- NVMe disklerin çalışma saati, hataları ve aşınması diskin kendi kaydından okunur.

### Ağ Kalite Testi
- Wi-Fi'de sinyal gücü, bant ve kanal gösterilir; öneriler buna göre verilir. Konum izni gerekmez.
- Kablolu ve Wi-Fi testlerinin geçmişi ayrı tutulur. Türü bilinmeyen eski kayıtlar ilk yeni testte silinir.
- **Düzeltme:** Wi-Fi sonucuna göre modeme hız sınırı girmek önerilebiliyordu; bu, kablolu cihazları da yavaşlatırdı. Böyle bir sınır girdiyseniz modeminizden kaldırın.

### Başlangıç
- Kapatılınca sorun çıkarabilecek bilinen programlar rozetle gösterilir: hile koruması, güvenlik, ses, dokunmatik yüzey. Hiçbiri kilitlenmez.

### Tanı Raporu
- Masaüstüne artık yalnız "Masaüstüne kaydet" derseniz dosya yazar.
- Önceki taramayla karşılaştırır: yeni, süren ve giderilen sorunlar ayrı görünür.

### Düzeltme: AMD yonga seti aracı
- EXE sürümünde Windows 11, eski bir Windows olarak algılanıyordu. "Sürücüleri Doğrudan Kur", pakette Windows 11 klasörü varken öbür klasördeki sürücüleri seçebiliyordu. Artık sürüm doğru okunur.

### İmzalı güncelleme
- Program, bu sürümden sonraki güncellemeleri kurmadan önce MrClean imzasını ve SHA256 özetini doğrular. Biri uymazsa kurmaz ve nedenini yazar.

## v2.0.10 (2026-12-12)

Bu sürümle MrClean donanımınızın ayarlarını denetliyor. Bellek hızı, bellek kanalı, ekran kartı yuvası, Resizable BAR ve ekran yenileme hızı okunur. Hiçbir ayar değiştirilmez: sorun varsa ne olduğu ve BIOS'ta ya da Windows'ta nereden düzeltileceği yazar.

### Yeni: Donanım ayarı denetimi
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

### Tanı Raporu
- Rapora **Donanım ayarları** bölümü eklendi. Uyarılar sonuç ekranında kart olarak görünür. Uyarı yoksa tek bir yeşil kart çıkar: "Donanım ayarları: N denetim, sorun yok".
- Son 14 günün disk (7 / 51 / 153) ve NTFS (55 / 98) hata kayıtları da okunur. "Sorun yok" satırı artık bunları da sayar.
- Windows Bellek Tanılama'nın son sonucu (son 180 gün) rapora eklenir. Test hata bulduysa uyarı olarak gösterilir.

## v2.0.9 (2026-12-06)

Bu sürümde, MrClean'den kaldırılan bir ayarı daha önce uyguladıysanız güncellemeden sonra ne olacağı belli. Bu ayar sessizce sistemde kalmaz: ya kendiliğinden Windows varsayılanına döner ya da size "kaldır / geri al" düğmesiyle gösterilir.

### Yeni: Kaldırılan ayarlar güncelleme penceresinde
- Güncelleme penceresinde yeni bir bölüm var: **MrClean'den kaldırılan ayarlar**. Bölüm yalnız sizin uyguladığınız ve hâlâ etkin olan ayarlar için görünür. Her satırda kaldırılma nedeni ve "Geri al" ya da "Kaldır" düğmesi bulunur.
- Zararlı olduğu anlaşılan ayarlar **Kendiliğinden düzeltildi** bölümünde görünür. Bunlar Windows varsayılanına otomatik döner.
- Her kaldırılan ayar bir kez işlenir; pencere sonraki açılışlarda aynı şeyi tekrar sormaz.
- Başka bir araçla ya da elle yapılmış ayarlara dokunulmaz. Bir ayar ancak MrClean'in uygulanan listesinde varsa işlenir.
- **Aktivite** sayfası kaldırılan ayarların eski kayıtlarını da geri alabilir. Bu kayıtlar yeniden uygulanamaz.
- **Tanı Raporu**, hâlâ uygulanmış duran kaldırılmış bir ayarı uyarı olarak gösterir ve oradan geri almanıza izin verir.

### Bu sürümde etkilenen ayarlar
- **[PROFİL] Düşük Gecikme + Tam Hız (Üniversal):** otomatik geri alınır. MrClean yalnız profilin yazdığı ve hâlâ profilin değerinde duran ayarları değiştirir. Bunlar MinRto, MaxUserPort, TcpTimedWaitDelay, DefaultTTL, CTCP, ECN, NetworkThrottlingIndex, SystemResponsiveness ve RSC'dir. Ayrı olarak uyguladığınız "Network Throttling Kapat", "SystemResponsiveness 10" ve "RSC Kapat" tweak'lerine dokunulmaz.
- **Timer Resolution 0.5ms (Espor):** bu ayar Araçlar > Timer Testi'ne taşındı. Eski sürümden kalan zamanlanmış görev "Kaldır" düğmesiyle silinebilir.
- **Gamebar Kapat** ve eski **SSD Optimize (8.3 Filename + Last Access + SysMain Disable)** adları yeni adlarına bağlandı ("Kol ile Game Bar Açmayı Kapat" ve "SSD Optimize (8.3 Filename + Last Access)"). Bu iki tweak uygulanmış görünmeye ve geri alınabilmeye devam eder.

## v2.0.8 (2026-12-05)

Bu sürümle, programı güncellediğinizde sizi etkileyen değişiklikler tek bir pencerede gösterilir. Tweaks listesi de daha hızlı yükleniyor.

### Yeni: Güncelleme sonrası "Bu sürümde sizi etkileyen değişiklikler" penceresi
- Program güncellendikten sonraki ilk açılışta görünür. Yalnız sizin uyguladığınız ayarlarla ilgili değişiklikleri listeler; uygulamadığınız ayarlar listelenmez.
- Bölümler:
  - **Kendiliğinden düzeltildi:** MrClean'in kendi onardığı şeyler.
  - **Yeniden uygulamanız gerekiyor:** düzeltilen hali ancak yeniden uygulanınca geçerli olan tweak'ler. "Yeniden uygula" ve "Hepsini yeniden uygula" düğmeleri var; yeniden başlatma gerekirse sonunda bir kez sorulur.
  - **Bilgi:** sizin bir şey yapmanız gerekmeyen değişiklikler.
  - **Etkin görünmeyen diğer ayarlar:** önceki Ayar Denetimi listesi.
- Gösterilecek bir şey yoksa pencere açılmaz. Eskiden güncellemeden sonra çıkan ayrı Ayar Denetimi ve onarım iletilerinin yerini alır.

### İyileştirmeler
- **Tweaks listesi daha hızlı yükleniyor.** Bu Windows'ta olmayan servislerin denetimi hızlandı ve her satırın uyumluluğu artık bir kez hesaplanıyor. Geliştiricinin bilgisayarında liste yaklaşık 4,3 saniye yerine 1,7–2 saniyede hazır. Araç ipuçları ilk gösterildiklerinde oluşturuluyor. Uygulama, geri alma ve durum denetimi değişmedi.
- İşlem kaydına açılış ve Tweaks listesi süreleri yazılıyor (`[BOOT]`, `[ÖLÇÜM]` satırları). Yavaş açılış bildirirken bu satırları paylaşabilirsiniz.

## v2.0.7 (2026-11-30)

Bu sürüm bir sorun olduğunda nedenini bulmaya yarayan **Tanı Raporu**'nu ve Microsoft Edge'i tamamen kaldıran yeni bir tweak'i ekliyor. Masaüstü kısayolunun eski sürümü açması, tek tek geri almada yeniden başlatma sorulmaması ve pano geçmişi geri alındıktan sonra Win+V'nin çalışmaması düzeltildi.

### Yeni: Tanı Raporu (Araçlar > Sistem ve Geçmiş)
- Bir sorun yaşadığınızda sorun türünü seçin: **Açılış / siyah ekran**, **Kopyala-yapıştır / ekran alıntısı** ya da **Diğer**. Ses, ağ ve oyun türleri sonraki sürümlerde gelecek.
- Tarama yalnız okur, hiçbir ayarı değiştirmez. Baktıkları: sistem bilgisi, uyguladığınız tweak'ler (tarihleriyle) ve şu an etkin olmayanlar, son 14 günün Windows olayları (beklenmeyen kapanma, mavi ekran, ekran kartı sürücüsü çökmesi, donanım hatası, Update hatası, program çökmesi) ve seçilen soruna özel denetimler.
- Belirtiyle ilgili olabilecek uygulanmış tweak'ler gerekçesi ve uygulandığı tarihle listelenir. Sorunun başladığı tarihi girerseniz "sorun başlamadan N gün önce uygulandı" yazar. **Bu tweak'i geri al** düğmesi normal Geri Al gibi çalışır.
- Rapor masaüstüne `MrClean_Tani_<tarih>.zip` olarak kaydedilir. Kullanıcı adı, bilgisayar adı, IP ve e-posta adresleri maskelenir. Hiçbir şey otomatik gönderilmez; dosyayı paylaşmak size kalmış.

### Yeni tweak: Microsoft Edge'i Tamamen Kaldır (Verileriyle)
- Windows AI > Tarayıcılar altında, risk düzeyi Yüksek, hiçbir profilde otomatik açılmaz.
- Edge'i kendi kaldırıcısıyla kaldırır; ardından yer imleri, kayıtlı şifreler, geçmiş, profil klasörleri, kısayollar ve kayıt defteri anahtarları silinir. Edge'in yeniden kurulmasını engelleyen Edge Update ilkesi yazılır.
- **Yer imleri ve şifreler kalıcı olarak silinir.** Saklamak istiyorsanız önce Edge'den dışa aktarın.
- WebView2 ve Edge Update korunur: Widgets, Office, Teams gibi WebView2 kullanan uygulamalar çalışmaya devam eder.
- Windows kaldırmayı reddederse hiçbir şey silinmez ve nedeni işlem kaydına yazılır. Yalnız Avrupa Ekonomik Alanı bölgesindeki bir bilgisayarda denendi; başka bölgelerde Windows reddedebilir.
- Yeniden kurulum ilkesi Microsoft belgesine göre etki alanına bağlı bilgisayarlar içindir; ev bilgisayarında Windows Update Edge'i yeniden kurabilir.
- Geri al Edge'i winget ile yeniden kurar (internet gerekir); silinen yer imleri ve şifreler geri gelmez.

### Düzeltmeler
- **Masaüstü kısayolu eski sürümü açıyordu.** "Onay sormadan başlat" açıkken, program bir sürüm EXE ile, sonra `Baslat.cmd` ile açıldıysa masaüstü kısayolu Program Files'taki eski EXE'yi açmaya devam ediyordu. Artık kısayol her zaman en son açtığınız dosyayı açar ve eski kopya silinir.
- **Tek tek geri almada yeniden başlatma sorulmuyordu.** Araçlar > Aktivite geçmişi ve Tanı Raporu'ndan geri alınan tweak yeniden başlatma ya da Gezgin'in yeniden başlatılmasını gerektiriyorsa artık Tweaks sekmesindeki gibi sorulur.
- **"Pano Geçmişini (Win+V) Kapat" geri alındıktan sonra Win+V çalışmıyordu.** Windows Gezgini Win+V kısayolunu yalnız açılırken kaydediyor; Ayarlar'daki pano geçmişi anahtarı da pano servisi yeniden başlayana kadar gri kalıyordu. Tweak artık uygulama ve geri almada pano servisini yeniden başlatır (o anda panodaki içerik silinir) ve Gezgin'in yeniden başlatılmasını ister.

## v2.0.6 (2026-11-20)

Bu sürüm, eski sürümlerden kalan ayar dosyasında bulunan eski bir tweak satırının listede yeniden görünmesini düzeltiyor. Yeni tweak eklenmedi.

### Düzeltme
- Programı Ekim 2026'dan önce kullananlarda Tweaks listesinde **"İşlemci Minimum Durumu %100 (Prizde, Kare Tutarlılığı)"** adlı eski bir satır görünebiliyordu. Bu satır, bugünkü "İşlemci Minimum Durumu %100 — Yalnız Oyun Açıkken (Prizde)" ayarının eski, kalıcı sürümüydü: oyun açık olsun olmasın güç planını sürekli %100'de tutuyordu. Ayar dosyasında kaldığı için program onu kullanıcının kendi eklediği bir ayar sanıyordu.
- Bu sürümle eski satır listeden kalkar.
- Eski satırı uygulamışsanız, ilk açılıştaki "Ayar Denetimi" penceresi "İşlemci Minimum Durumu %100 — Yalnız Oyun Açıkken" ayarını yeniden uygulamanızı önerir. Uyguladığınızda yalnız oyun açıkken çalışan ajan kurulur ve eski kalıcı %100 ayarı Windows'un varsayılan değerine döner.

## v2.0.5 (2026-11-20)

Bu sürüm, program güncellendikten sonra yeniden uygulanması gereken ayarları ilk açılışta bildiriyor ve eski sürümün "Sensör Servislerini Kapat" ayarının bıraktığı sorunu kendiliğinden düzeltiyor. Yeni tweak eklenmedi.

### Güncelleme sonrası ayar denetimi
- Program, güncellendiğini ilk açılışta algılıyor ve daha önce uyguladığınız ayarları hemen kontrol ediyor (eskiden yalnız Windows / sürücü güncellemesinden sonra ya da haftada bir yapılıyordu).
- Uygulanmış görünmeyen ayar varsa "Ayar Denetimi" penceresi açılır: Evet ile Tweaks sekmesinde işaretlenir, UYGULA ile yeniden uygularsınız. Hayır derseniz bu ayarlar "uyguladıklarım" listesinden çıkarılır ve bir daha sorulmaz.
- Bir ayarın uygulanmış görünmemesinin nedeni, yeni sürümde o ayarın denetiminin değişmesi ya da bir Windows / sürücü güncellemesinin ayarı geri alması olabilir.

### Sensör Servislerini Kapat
- v2.0.3 ve öncesinde bu ayar SensorService'i de kapatıyordu; kapalıyken Windows Ayarlar > Sistem > Güç sayfası çöküyordu (v2.0.4'te ayar düzeltildi).
- Bu ayarı eski sürümde uyguladıysanız, SensorService ilk açılışta kendiliğinden eski ayarına döndürülür ve bir iletiyle bildirilir. Yalnız MrClean'in kapattığı servis açılır; başka bir araçla kapatılmışsa dokunulmaz. Diğer iki sensör servisi kapalı kalır.

### v2.0.4'ten gelenler için
- v2.0.4'te denetimi değişen ayarlar (oyun ajanı "İşlemci Minimum Durumu %100 — Yalnız Oyun Açıkken", Copilot ve Recall sabitlemeleri, Görsel Efektler: Özel) yeniden uygulanmadıysa ilk açılıştaki pencerede listelenir.

## v2.0.4 (2026-11-20)

Bu sürüm format sonrası toplu Uygula'da çıkan doğrulama hatalarını, Windows Ayarlar > Güç sayfasının çökmesini ve "Görsel Efektler: Özel" ayarını düzeltiyor; oyun ajanına EPP ayarını ve iki yeni güç tweak'ini ekliyor.

### Yeni
- **Uykuyu ve Hazırda Beklemeyi Kapat (Prizde: Asla)** ve **Ekranın Kapanmasını Engelle (Prizde: Asla)**: etkin güç planında prizdeyken uyku, hazırda bekletme ve ekran zaman aşımını "Hiçbir zaman" yapar. Geri alma önceki değere, yedek yoksa planın Windows varsayılanına döner. Ekran ayrı satır, çünkü OLED ekranlarda sabit görüntü iz bırakabilir.

### Oyun ajanı ("İşlemci Minimum Durumu %100 — Yalnız Oyun Açıkken")
- Oyun açıkken işlemci minimumunun yanında **işlemci enerji performansı tercihini (EPP) de 0** yapar; oyun kapanınca ikisi de önceki değere döner.
- Ölçüm (Ryzen 7 9800X3D, Dengeli plan, Benchmark'ın CS2 benzeri yükü, 3'er tur): minimum %100 iken EPP 25 → 0, ortalama 798 → 903 FPS, 1% low 765 → 829.
- **Bu tweak'i daha önce uyguladıysanız satır pasif görünür; yeniden Uygula** yeni ajanı kurar.
- Benchmark, bu tweak uygulanmışsa ölçüm süresince aynı oyun koşulunu kurar ve sonunda geri alır; karşılaştırma penceresinde "oyun koşulu" yazar. Önceki sürümlerde benchmark bu koşul olmadan ölçüyordu, bu yüzden eski ölçümlerle doğrudan karşılaştırmayın.

### Düzeltmeler
- **Sensör Servislerini Kapat:** artık SensorService'e dokunmuyor. Kapalıyken Windows Ayarlar > Sistem > Güç sayfası çöküyordu. Satır yeni adıyla tanınır, yeniden uygulamanız gerekmez.
- **Görsel Efektler: Özel:** menü, araç ipucu ve denetim animasyonları oturumda açık kalıyordu; artık her efekt tek tek kapatılıyor ve denetim oturumdaki gerçek durumu da kontrol ediyor.
- **NVIDIA Optimizasyonu:** ağ kartını yeniden başlatan bir tweak'ten hemen sonra Inspector indirilemiyordu. Inspector artık tweak'ler uygulanmadan önce indiriliyor; indirme başarısız olursa ağ beklenip yeniden deneniyor.
- **Tanılama Hizmet Konağını Kapat:** Windows'un korumalı servis anahtarında ayar servis yöneticisi üzerinden değiştiriliyor; geri alma da aynı yolla.
- **Telemetri Zamanlanmış Görevleri:** Windows'un yöneticiye bile kapattırmadığı görev listeden çıkarıldı; reddedilen başka bir görev olursa kayda adıyla yazılıyor ve doğrulamada atlanıyor.
- **Copilot ve Recall Görev Çubuğu Sabitlemeleri:** Explorer'ın geri çevirdiği değer düzeltildi; denetim görev çubuğundaki gerçek sabitlemeye bakıyor.

### Açıklamalar
- **Yüksek Performans Güç Planı:** yonga seti sürücüsünün güç profili planın işlemci minimumunu ve EPP'sini değiştirebiliyor (ölçülen bilgisayarda minimum %0, EPP 10). Plan tek başına oyun koşulunu kurmaz; bunu oyun ajanı yapar. Açıklama buna göre güncellendi.
- **İşlemci Boşta Durumlarını Kapat:** EPP ile ilgili cümle yeni ölçümle uyumlu hale getirildi.

## v2.0.3 (2026-11-15)

Bu sürüm Tweaks sekmesini toparlıyor (kategori düzeni, adlar, risk etiketleri, önerilen profiller) ve NVIDIA optimizasyonu ile ayar denetimindeki hataları düzeltiyor. Yeni tweak eklenmedi.

### Tweaks sekmesi
- **Kategori düzeni:** "Sistem ve Oyun" ikiye ayrıldı. **Oyun** 11 satır (Oyun Özellikleri, Oyun Performansı); **Sistem** 20 satır (Klavye ve Menü, Açılış ve Oturum, Bellek ve Arka Plan, Depolama). "Gelişmiş Sistem (Batch)" artık **Gelişmiş Sistem**; bütün satırları alt başlıklı (Arama ve Copilot, Windows Update, Güvenlik Sıkılaştırma). Hiçbir ayar silinmedi, yaptıkları iş aynı.
- **Adlar:** 13 ayarın adı sadeleşti (örnek: "Çekirdek Park Etmeyi Kapat", "USB Seçici Askıya Almayı Kapat", "Şifresiz Girişi Kapat"). Daha önce uyguladığınız ayarlar yeni adlarıyla tanınır; yeniden uygulamanız gerekmez.
- **Risk etiketleri:** etiketi olmayan 48 ayara risk düzeyi yazıldı (42 düşük, 6 orta).

### Önerilen profiller
- **Oyun:** Yapışkan Tuşları Kapat eklendi. Nihai Performans planının seçildiği bilgisayarlarda "İşlemci minimum %100 — yalnız oyun açıkken" satırı artık birlikte seçilmiyor (ikisi aynı işi yapıyordu).
- **Hız:** Chrome arka planda çalışmasın, Discord donanım hızlandırması ve Debloat'taki "Servisler — Güvenli" satırlarının tamamı eklendi.
- **Gizlilik:** Wi-Fi'li dizüstülerde "Konum Hizmetlerini Tamamen Kapat" profile girmiyor.

### NVIDIA optimizasyonu
- Profil içe aktarıldıktan sonraki doğrulama sıkılaştı: yazılmamış bir ayar artık "doğrulandı" sayılmıyor.
- NVIDIA Profile Inspector sabit sürümle (v3.0.2.1) indiriliyor ve dosyanın SHA256 özeti doğrulanıyor.
- PhysX / geliştirici araçları ayarı doğru kayıt defteri yoluna yazılıyor.

### Ayar denetimi
- Sürücü ya da Windows güncellemesinden sonra çıkan denetim artık DNS ve güç planı satırlarını sormuyor (bilerek değiştirilen tercihler).
- Denetimi neyin tetiklediği (Windows, ekran kartı ya da ağ kartı; eski → yeni değer) kayda yazılıyor.
- Tweak denetimi sonundaki "değişen: yok — her şey yerinde" satırı, önceki denetim kaydı eskiyse de doğru karşılaştırma yapıyor.

### Diğer
- Timer testi penceresi sabit 0,5 ms yerine kayıtlı hedefi kullanıyor.

## v2.0.2 (2026-11-08)

Bu sürümdeki ayarların çoğu eklenmeden önce ve sonra ölçüldü; kazancı görünmeyen ya da yan etkisi olan ayarlar programa alınmadı. Yeni **🧩 Uygulamalar** kategorisi, Intel / AMD üretici servisleri ve yer değiştiren güncelleme düğmeleri de bu sürümde.

### Yeni ayarlar
- **Servis İşlemlerini Birleştir (svchost):** servisler 3,5 GB altı bilgisayarlardaki gibi gruplanır. Ölçüm (32 GB): svchost 72 → 40, toplam işlem 192 → 158, kullanılan RAM ~370 MB az. Ping ve ortalama FPS değişmedi.
- MMCSS arka plan payı %10, masaüstü vsync boşta zaman aşımı, Hata Toleranslı Yığın (FTH), Uyku İzleme Günlüğü (SleepStudy), Windows Arama'nın konum / web kullanımı, Ethernet gönderim arabelleği, Depolama Algısı. Ölçümde performans farkı görülmedi; tercih olarak sunuluyor, açıklamalarında yazıyor.
- **NVIDIA tweak'i:** ekran kartı sürücüsü değişince ayarlar bir kez doğrulanır (kayıt defteri hemen, profil arka planda).

### 🧩 Uygulamalar (yeni kategori)
- **Discord:** Windows ile başlamasın; donanım hızlandırmayı kapat (ölçüm: özel bellek 896 → 577 MB, ekran kartı belleği 162 → 0 MB). Discord açıksa onay istenir, kapatılıp yeniden açılır; ayar dosyasında yalnız ilgili ayar değişir.
- **Chrome:** kapatınca arka planda çalışmasın; yazım denetimi ve geri bildirim verisini göndermesin.
- **Çevre birimleri:** Logitech G HUB sanal kumanda sürücüleri, SteelSeries Sonar sanal ses sürücüsü (riskli, yalnız kuruluysa).
- Satırlar yalnız ilgili program kuruluysa etkin.

### 🧹 Debloat
- **Intel / AMD üretici servisleri** (yalnız kuruluysa görünür): Intel Driver & Support Assistant, Graphics Command Center, ME WMI, AMD Crash Defender; riskli: Intel AMT, RST arayüzü, Optane, içerik koruma.
- Yazdırma, Windows Arama, Pano Geçmişi ve Bağlı Cihazlar satırları artık yalnız "Devre dışı" yapıyor: test sanal makinesinde "El ile" ya özelliği bozdu ya da hiçbir kazanç sağlamadı.
- Bir servis geri alınınca servis yöneticisi de güncelleniyor; servis başlamazsa nedeni kayda yazılıyor (önceden Windows Arama geri alınınca durmuş kalabiliyordu).
- Ölçüm: bu PC'de 20 Debloat satırı ~60 MB RAM ve 2 işlem kazandırdı; Debloat'ın asıl faydası arka plan işlerini ve saldırı yüzeyini azaltmak.

### Arayüz
- Sol menüdeki düğme artık **Program Güncelle:** yeni sürümü kontrol eder, yeni sürüm varsa "🔔 Yeni sürüm" olur ve güncelleme penceresini açar.
- **Ayarlar > Temizlik Veritabanı (Winapp2.ini):** yüklü / sunucu sürümü, yeni sürümde "YENİ" etiketi; güncelleme, listeyi yenileme ve klasör kartın içinde.
- **Ayar denetimi:** sürücü / Windows güncellemesinden sonra çıkan uyarı, ayarların değişiklikle ilgisi olmayabileceğini söylüyor; "Hayır" denen ayarlar bir daha sorulmuyor.

### Eklenmeyenler (ölçüldü ya da riskli)
Ethernet kesme birleştirme, UDP (AFD) eşiği, NTFS memoryusage, Steam GPU hızlandırma kapatma (RAM'i ~520 MB artırıyordu), Stix çekirdek / zamanlayıcı paketi (15 değer, kazanç yok), Intel MSR betiği, EPP.

## v2.0.1 (2026-11-01)

Tweaks'e yeni **🧹 Debloat** kategorisi: Windows servislerini temiz kurulum varsayılanına göre, yedekli ve geri alınabilir şekilde kapatma. Ayrıca bütün ileti pencereleri yeni görünüme geçti ve Uygula akışı tek karta toplandı.

### 🧹 Debloat
- Servis kapatan mevcut 9 tweak bu kategoriye taşındı.
- 20 yeni "Güvenli" servis ayarı (ör. Windows Media Player ağ paylaşımı, Insider, iSCSI, Çevrimdışı Dosyalar, eşler arası ağ, Karma Gerçeklik).
- 17 yeni "Riskli" servis ayarı (ör. Yazdırma Biriktiricisi, Windows Arama, Konum, Pano Geçmişi, Bağlı Cihazlar, Kamera, Mobil Etkin Nokta, Hyper-V konuk servisleri).
- Varsayılanı "Otomatik" olan servislerde satırda **El ile | Devre dışı** seçimi.
- Geri alma, servisin değiştirilmeden önceki değerine döner; yedek yoksa Windows'un temiz kurulum varsayılanına döner.
- Bu Windows sürümünde bulunmayan servisler pasif görünür.
- Donanım / ortam algılama: yazıcı, tarayıcı, kamera, sensör, Bluetooth, hücresel modem, Wi-Fi, etki alanı, Insider, sanal makine vb. bulunursa satır kırmızı uyarılı olur ve seçince onay ister.

### Tweaks
- Yeni ayarlar: görev çubuğu bildirim rozetlerini gizle, uygulama yanıp sönmesini kapat, düşük disk alanı uyarısını kapat, masaüstü sağ tık menüsüne "BIOS / UEFI'ye yeniden başlat" (UAC onayı ister), güç menüsünden "Uyku"yu gizle.
- NetBIOS ayarı LMHOSTS aramasını da kapatıyor.
- Önerilen profiller yenilendi: v2.0.0 ayarları eklendi, donanıma göre kurallar (HDD, Ethernet, Wi-Fi, dizüstü, iki GPU, çift CCD X3D), AMD Adrenalin ayarı yalnız program kuruluysa.
- Ağ ve Ping: [SIFIRLA] Windows Varsayılanları bütün alt kategoriyi sıfırlar, etkilenen ayarlar anında görünür.
- Offload Profili / Alım Arabelleği yalnız değeri değişen ağ kartını yeniden başlatır; Uygula sırasında pencere donmuyor (önceden ~34 sn).
- RSS ayarı Realtek kartlarda doğru algılanıyor.

### Arayüz
- Uygula: ilerleme katmanı ve tek onay kartı (eşitleme, yüksek risk, GPU ve geri yükleme noktası soruları bir arada); Hızlı Geri Al aynı kartta.
- Bütün ileti ve metin giriş pencereleri programın temasında (Windows'un düz kutuları kaldırıldı).
- Defender istisnaları: oyun dışı istisnalar "Manuel" satırı ve filtresi; dar pencerede düzen düzeltildi.
- Benchmark durdurulabilir ("Durdur" düğmesi, kapatırken onay).

### Düzeltmeler
- Ağ Kalite Testi: geçmiş kaydının bozulması ve donan Kapat düğmesi.
- DNS'te "zaten uygulanmış" bildirimi, Benchmark tarih biçimi.

## v2.0.0 (2026-10-16)

v1.2.30'dan bu yana en büyük güncelleme: arayüz baştan tasarlandı, Tweaks bölümü 93'ten 210 ayara çıktı, sık kullanılan işlemler belirgin şekilde hızlandı.

### Yeni arayüz
- Bütün sayfalar yeni koyu tasarımda: sol menü, sayfa başına özet kutuları, alttan açılan işlem kayıtları paneli, ince durum çubuğu.
- Arayüz yazı tipi Inter (programa gömülü, ayrı kurulum gerekmez).
- Bütün alt pencereler (Ayarlar, profil, Winget listesi, DNS / ağ testleri vb.) aynı görünüme getirildi.
- Yeni program simgesi.
- Temizlik: dört sekme tek sayfada, öğe başına boyut, seçili özet ve son temizlikler.
- Onarım, Araçlar, Winget, Başlangıç, Dosya Boyutu, Çökme Analizi ve Genel Bakış sayfaları yeniden düzenlendi.
- Tweak satırlarında açıklama kutusu: üzerine gelince ayarın ne yaptığı ve risk düzeyi görünür.

### Tweaks
- 210 ayar (v1.2.30'da 93): gizlilik, telemetri, reklam ve öneriler, görev çubuğu, arama, Windows Update, ağ ve ping, Wi-Fi, ses, GPU / ekran, güvenlik sıkılaştırma, düşük gecikme / oyun.
- Her ayarın bu bilgisayardaki gerçek durumu denetlenir; Uygula sonrası değişenler yeniden doğrulanır.
- Her ayarın risk etiketi ve açıklaması var; bu Windows sürümünde ya da donanımda çalışmayanlar ayrıca belirtilir.
- Güç planı değişince plana bağlı ayarlar yeni plana taşınır.
- Bu sürümde eklenen ayarlarda "YENİ" rozeti.
- Oyun ayarları (Windows'un kendi mekanizmalarıyla, ek program gerektirmez):
  - İşlemci minimum durumu %100, yalnız oyun açıkken (prizde).
  - Oyunlara yüksek işlemci önceliği.
  - CS2: işlemci çekirdeği 0'ı oyundan ayırma (geliştiricinin sisteminde gerçek CS2 ölçümü: ortalama FPS +%3,9, 1% low +%9,2).

### Ses
- Otomatik Ses: kulaklık / hoparlör / mikrofon için EQ profilleri (Equalizer APO), oyun açılınca "Oyun" modu, kapanınca varsayılan mod.

### Hız (geliştiricinin sisteminde ölçüldü)
- Açılış: ~6 sn → ~2,9 sn.
- Tweak denetimi (208 ayar): 11,9 sn → 3,7 sn.
- Dosya Boyutu taraması (C:\): 18,7 sn → 2,9 sn.
- Genel Bakış canlı güncellemesi: tik başına ~130 ms → 0,5 ms.

### Düzeltmeler
- SFC / DISM sırasında pencerenin donması giderildi.
- Kullanıcı ayar dosyası tweak risk etiketlerini ezmiyor.
- Yeni sürüm bildirimi doğru yere yönlendiriyor (durum çubuğuna tıklayın ya da Ayarlar > Şimdi Kontrol Et).
- Görünüm ayarlarından sonra masaüstü ve açık Gezgin pencereleri yenileniyor.

### Kaldırılanlar
- Araçlar menüsündeki MSI Utility, NVIDIA Profile Inspector girişi ve web araçları (Sürücü Yedeği artık Araçlar sayfasında kart).
