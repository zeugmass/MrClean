<div align="center">

<img src="docs/images/logo.png" alt="MrClean logosu" width="88">

# MrClean

**Windows 10 / 11'i temizleyin, onarın, ayarlayın ve işe yarayıp yaramadığını ölçün.**

[![Son sürüm](https://img.shields.io/github/v/release/zeugmass/MrClean?label=s%C3%BCr%C3%BCm&color=4C8DFF)](https://github.com/zeugmass/MrClean/releases/latest)
[![İndirme](https://img.shields.io/github/downloads/zeugmass/MrClean/total?label=indirme&color=4C8DFF)](https://github.com/zeugmass/MrClean/releases)
![Windows 10 / 11](https://img.shields.io/badge/Windows-10%20%2F%2011-4C8DFF)

[English](README.md) · Türkçe

</div>

![MrClean, Araçlar sayfası](docs/images/tools-tr.png)

## Kurulum

PowerShell'i açın (yönetici gerekmez) ve çalıştırın:

```powershell
irm https://raw.githubusercontent.com/zeugmass/MrClean/main/Kur.ps1 | iex
```

[Betik](Kur.ps1) son sürümü indirir, imzasını ve SHA-256 özetini doğrular. Biri uymazsa hiçbir şey kurmaz. Güncellemek için aynı komutu yeniden çalıştırın.

İsterseniz `TemizlikAsistani.exe` dosyasını [son sürümden](https://github.com/zeugmass/MrClean/releases/latest) indirip doğrudan çalıştırın. Kurulum gerekmez.

> [!IMPORTANT]
> MrClean sistem ayarlarını değiştirir ve yönetici olarak çalışır. Bir ayarı uygulamadan önce açıklamasını ve risk etiketini okuyun, Ayarlar'dan geri yükleme noktası oluşturun.

## Özellikler

| Bölüm | Ne yapar |
|---|---|
| **Tweaks** | Gizlilik, telemetri, güncelleme, ağ, ses ve oyun için 200'den fazla Windows ayarı. Her birinin bilgisayarınızdaki durumu, açıklaması ve risk etiketi görünür. |
| **Temizlik** | Tarayıcı, uygulama ve sistem artıkları. Silmeden önce neyin silineceğini ve ne kadar yer açılacağını görürsünüz. |
| **Onarım** | SFC, DISM, ağ ve DNS sıfırlama tek tıkla. |
| **Ölçüm** | Oyun oturumları (FPS, %1 low, takılmalar), sürücü adıyla DPC / ISR gecikmesi, işlemci yükü, RAM gecikmesi ve hızı, yük altında ağ kalitesi, zamanlayıcı çözünürlüğü. |
| **Winget** | Uygulamaları güncelleme, kaldırma ve toplu kurma. |
| **Başlangıç** | Windows ile açılan program ve görevleri görme, kapatma. |
| **Analiz** | En büyük dosya ve klasörler; uygulama ve sistem çökmeleri, olası nedeniyle. |
| **Geri alma** | Son 100 işlemi gösteren aktivite geçmişi; tek tek ya da toplu geri alma. |

Arayüz Türkçe, İngilizce ve Fransızca kullanılabilir.

## Sık sorulanlar

<details>
<summary><b>"Windows bilgisayarınızı korudu" uyarısı çıkıyor</b></summary>
<br>

EXE'nin Windows kod imzalama sertifikası yok; bu yüzden SmartScreen, tarayıcıyla indirilen dosyada uyarabilir. **Ek bilgi > Yine de çalıştır** deyin. Önce dosyayı doğrulayabilirsiniz:

```powershell
Get-FileHash .\TemizlikAsistani.exe -Algorithm SHA256
```

Sonuç, aynı sürümün `SHA256SUMS.txt` dosyasındaki değerle aynı olmalı.
</details>

<details>
<summary><b>MrClean bazen 10 saniye kadar geç açılıyor</b></summary>
<br>

Microsoft Defender, henüz tanımadığı bir programı çevrimiçi denetlerken bekletebilir. Bu çoğunlukla yeni sürümün ilk açılışında olur.
</details>

<details>
<summary><b>Güncellemeler nasıl korunuyor?</b></summary>
<br>

v2.0.11'den beri her sürümün özet listesi, GitHub'da durmayan bir RSA-3072 anahtarıyla imzalanır. İmza ya da özet uymazsa MrClean güncellemeyi kurmaz.
</details>

<details>
<summary><b>MrClean verilerini nerede tutuyor?</b></summary>
<br>

`%APPDATA%\MrClean` klasöründe: ayarlar, geçmiş ve günlükler.
</details>

## Geliştirme

MrClean, PowerShell 5.1 ve WPF ile yazılmıştır. Derleme ve yayınlama: [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md). Sürüm geçmişi: [CHANGELOG.md](CHANGELOG.md).

Sorun mu buldunuz? [Bildirin](https://github.com/zeugmass/MrClean/issues) ve Araçlar sayfasındaki Tanı Raporu'nu ekleyin. Paylaşmadan önce içeriğine bakın.

## Teşekkürler

- Temizlik kuralları: [Winapp2.ini](https://github.com/MoscaDotTo/Winapp2) (çalışırken indirilir)
- Arayüz yazı tipi: [Inter](https://rsms.me/inter/), [SIL Open Font License 1.1](licenses/Inter-OFL.txt)

## Lisans

Telif hakkı (C) 2026 zeugmass. MrClean, [GNU Genel Kamu Lisansı v3.0](LICENSE) ile lisanslanmıştır. Inter yazı tipi ve Winapp2.ini kuralları kendi lisanslarına tabidir.
