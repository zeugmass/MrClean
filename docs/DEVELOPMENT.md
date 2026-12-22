# Geliştirme

MrClean tek dosyadır: `TemizlikAsistani.ps1` (PowerShell 5.1 + WPF). EXE, bu dosyanın [PS2EXE](https://github.com/MScholtes/PS2EXE) ile derlenmiş halidir.

## Depo yapısı

```
MrClean/
├── TemizlikAsistani.ps1      Programın tamamı
├── Baslat.cmd                Yönetici izniyle başlatıcı (yanında EXE varsa onu açar)
├── Kur.ps1                   Tek komutla kurulum. Adresi yayında: taşımayın
├── CHANGELOG.md              Sürüm notları; yayın açıklaması buradan alınır
├── LICENSE                   GPL-3.0
├── assets/mrclean.ico        Program simgesi
├── build/
│   ├── Build-Local.ps1       Yerel EXE derleme
│   └── Surum-Imza.ps1        Taslak sürümü denetleme, imzalama, yayınlama
├── docs/
│   ├── KOD_HARITASI.md       Kod haritası
│   ├── BeniOku.txt           Sürümle dağıtılan kullanım kılavuzu
│   └── images/               README görselleri
├── licenses/                 Üçüncü taraf lisansları
└── .github/workflows/        Etiketle çalışan derleme
```

## Yerel derleme

```powershell
.\build\Build-Local.ps1
```

EXE depo köküne yazılır. Kökte EXE varken `Baslat.cmd` betiği değil onu açar; denemeden sonra silin.

## Kod kuralları

- `TemizlikAsistani.ps1` **UTF-8 BOM + CRLF** olmalı.
- Sözdizimi denetimi:

  ```powershell
  $e = $null; [void][System.Management.Automation.Language.Parser]::ParseFile("$PWD\TemizlikAsistani.ps1", [ref]$null, [ref]$e); $e.Count
  ```

- Tweak tanımındaki `Since="X.Y.Z"`, ana ve ara sürümü `AppVersion` ile aynıysa programda "YENİ" rozeti gösterir.
- Sürüm numarası: ana sürüm büyük ya da geriye uyumsuz değişiklik, ara sürüm yeni özellik, yama hata düzeltmesi.

## Sürüm yayınlama

1. `TemizlikAsistani.ps1` içinde `$global:AppVersion` değerini yükseltin.
2. `CHANGELOG.md` içinde "Yayınlanmadı" başlığını `## vX.Y.Z (YYYY-AA-GG)` yapın. Başlık etiketle aynı olmalı; altındaki metin yayın açıklaması olur ve programın güncelleme penceresinde görünür.
3. Gönderin ve etiketleyin:

   ```powershell
   git add TemizlikAsistani.ps1 CHANGELOG.md
   git commit -m "vX.Y.Z - ..."
   git push
   git tag vX.Y.Z
   git push origin vX.Y.Z
   ```

4. GitHub Actions sözdizimini, sürüm / etiket eşleşmesini ve imza anahtarlarını denetler, EXE'yi derler, özetleri çıkarır ve **taslak** sürüm açar.
5. İmzalama betiği derlemeyi etiketteki kaynakla karşılaştırır, imzalar ve yayınlar. İmzasız sürümü program kurmaz.

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File .\build\Surum-Imza.ps1
   ```

## Güncelleme güvenliği

| Katman | Açıklama |
|---|---|
| TLS 1.2+ | GitHub API ve indirmeler |
| İmza | `SHA256SUMS.txt`, sürüm numarasıyla birlikte RSA-3072 ile imzalanır. Gizli anahtar GitHub'da durmaz |
| SHA-256 | İndirilen dosyanın özeti imzalı listeyle eşleşmezse güncelleme iptal edilir |
| Boyut | Beklenmeyen boyuttaki dosya reddedilir |
| Değişim | Eski dosya yedeğe alınır, yenisi yerleştirilir, program yeniden başlar |
