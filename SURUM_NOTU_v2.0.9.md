# MrClean v2.0.9

Bu sürümde, MrClean'den kaldırılan bir ayarı daha önce uyguladıysanız güncellemeden sonra ne olacağı belli. Bu ayar sessizce sistemde kalmaz: ya kendiliğinden Windows varsayılanına döner ya da size "kaldır / geri al" düğmesiyle gösterilir.

## Yeni: Kaldırılan ayarlar güncelleme penceresinde
- Güncelleme penceresinde yeni bir bölüm var: **MrClean'den kaldırılan ayarlar**. Bölüm yalnız sizin uyguladığınız ve hâlâ etkin olan ayarlar için görünür. Her satırda kaldırılma nedeni ve "Geri al" ya da "Kaldır" düğmesi bulunur.
- Zararlı olduğu anlaşılan ayarlar **Kendiliğinden düzeltildi** bölümünde görünür. Bunlar Windows varsayılanına otomatik döner.
- Her kaldırılan ayar bir kez işlenir; pencere sonraki açılışlarda aynı şeyi tekrar sormaz.
- Başka bir araçla ya da elle yapılmış ayarlara dokunulmaz. Bir ayar ancak MrClean'in uygulanan listesinde varsa işlenir.
- **Aktivite** sayfası kaldırılan ayarların eski kayıtlarını da geri alabilir. Bu kayıtlar yeniden uygulanamaz.
- **Tanı Raporu**, hâlâ uygulanmış duran kaldırılmış bir ayarı uyarı olarak gösterir ve oradan geri almanıza izin verir.

## Bu sürümde etkilenen ayarlar
- **[PROFİL] Düşük Gecikme + Tam Hız (Üniversal):** otomatik geri alınır. MrClean yalnız profilin yazdığı ve hâlâ profilin değerinde duran ayarları değiştirir. Bunlar MinRto, MaxUserPort, TcpTimedWaitDelay, DefaultTTL, CTCP, ECN, NetworkThrottlingIndex, SystemResponsiveness ve RSC'dir. Ayrı olarak uyguladığınız "Network Throttling Kapat", "SystemResponsiveness 10" ve "RSC Kapat" tweak'lerine dokunulmaz.
- **Timer Resolution 0.5ms (Espor):** bu ayar Araçlar > Timer Testi'ne taşındı. Eski sürümden kalan zamanlanmış görev "Kaldır" düğmesiyle silinebilir.
- **Gamebar Kapat** ve eski **SSD Optimize (8.3 Filename + Last Access + SysMain Disable)** adları yeni adlarına bağlandı ("Kol ile Game Bar Açmayı Kapat" ve "SSD Optimize (8.3 Filename + Last Access)"). Bu iki tweak uygulanmış görünmeye ve geri alınabilmeye devam eder.

## Kurulum / güncelleme
- v2.0.8 ve öncesi kullanıcıları: sol menüdeki **Program Güncelle**'ye ya da durum çubuğundaki "Yeni sürüm" bildirimine tıklayın.
- Yeni kurulum: `TemizlikAsistani.exe`'yi indirin, `SHA256SUMS.txt` ile doğrulayın, çalıştırın (yönetici izni ister).
- EXE imzasız olduğu için SmartScreen uyarısı çıkabilir: Ek bilgi > Yine de çalıştır.
