# MrClean kurulum betigi. Kullanim (PowerShell, yonetici gerekmez):
#   irm https://raw.githubusercontent.com/zeugmass/MrClean/main/Kur.ps1 | iex
# GitHub'daki son surumu indirir; MrClean imzasini ve SHA256 ozetini dogrular, dogrulanamazsa hicbir sey kurmaz.
# Kurulum: %LOCALAPPDATA%\Programs\MrClean\TemizlikAsistani.exe + Masaustu / Baslat menusu kisayolu. Ayni komut guncellemek icin de calisir.
# Imza dogrulamasi programdaki Test-MrCleanUpdateSignature ile aynidir; acik anahtarlar $global:UpdatePublicKeys ile ayni olmalidir.
# Not: dosya UTF-8 (BOM'suz) kalmali; irm | iex ile calisir.

function Test-MrCleanKurImza([byte[]]$Sums, [string]$SigText, [string]$Tag, [string[]]$Keys) {
    $data = [byte[]]([Text.Encoding]::UTF8.GetBytes("MrClean-update-v1`n$Tag`n") + $Sums)
    $hex = { param($h) , [Runtime.Remoting.Metadata.W3cXsd2001.SoapHexBinary]::Parse($h).Value }
    $sigs = @("$SigText" -split '\s+' | Where-Object { $_ -match '^[0-9a-fA-F]{768}$' } | Select-Object -First 4)
    foreach ($k in $Keys) {
        $rsa = New-Object Security.Cryptography.RSACryptoServiceProvider
        try {
            $rp = New-Object Security.Cryptography.RSAParameters; $rp.Modulus = & $hex $k; $rp.Exponent = [byte[]](1, 0, 1); $rsa.ImportParameters($rp)
            foreach ($sg in $sigs) { if ($rsa.VerifyData($data, [byte[]](& $hex $sg), [Security.Cryptography.HashAlgorithmName]::SHA256, [Security.Cryptography.RSASignaturePadding]::Pkcs1)) { return $true } }
        } finally { $rsa.Dispose() }
    }
    return $false
}

# Indirilen dosyalari dogrular. Donus: hata metni ya da '' (dogru)
function Test-MrCleanKurDosyalari([string]$Klasor, [string]$Tag, [string[]]$Keys) {
    $sumsYol = Join-Path $Klasor 'SHA256SUMS.txt'; $sigYol = Join-Path $Klasor 'SHA256SUMS.txt.sig'; $exe = Join-Path $Klasor 'TemizlikAsistani.exe'
    if (-not (Test-Path -LiteralPath $sumsYol)) { return 'SHA256SUMS.txt indirilemedi.' }
    if (-not (Test-Path -LiteralPath $sigYol)) { return "$Tag surumunde MrClean imzasi yok." }
    $sums = [IO.File]::ReadAllBytes($sumsYol)
    if (-not (Test-MrCleanKurImza $sums ([IO.File]::ReadAllText($sigYol)) $Tag $Keys)) { return 'Imza MrClean anahtariyla uyusmuyor. Dosyalar degistirilmis olabilir.' }
    $beklenen = $null
    foreach ($l in [Text.Encoding]::ASCII.GetString($sums) -split "`n") { if ($l.Trim() -match '^([0-9a-fA-F]{64})\s+\*?TemizlikAsistani\.exe$') { $beklenen = $Matches[1] } }
    if (-not $beklenen) { return 'Imzali listede TemizlikAsistani.exe yok.' }
    if ((Get-FileHash -LiteralPath $exe -Algorithm SHA256).Hash -ne $beklenen.ToUpperInvariant()) { return 'TemizlikAsistani.exe ozeti imzali listeyle uyusmuyor.' }
    return ''
}

function Install-MrClean {
    param([string]$Hedef = (Join-Path $env:LOCALAPPDATA 'Programs\MrClean'), [switch]$KisayolYok, [switch]$Baslatma, [string]$Etiket = '')
    $ErrorActionPreference = 'Stop'; $ProgressPreference = 'SilentlyContinue'
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    $keys = @(
        'a8ec43a627910eddf1e449ba250999b75ae25a0b9775939c5f60265b1f78482375ec5140ec5b43867b64bed77a66eb70d8bb1940b7687be1ab383813b0afb26796a6724124af4ff9d706fbd38042646f36bd7a241bd6055dc430f841004ef49ffb9cfc15fa12be510ae15f2c4e60dc16789246fd8b055268462e723afc1e36a8e2c84d3c418d2081cc2c85bac1a14915e4c96c0d80078331c9e6f6ddfafe0e2b7ebd944121973bab08e381f21ae476f0549885a1af02fb0eb83c7f4bb9bce70b7b5c160153ba0ea7b079fd319cdb1d9c6e408fdc160f8cbc8ba23b16cb547fcf8736adcc512ca26bba3964876b71bf2ff04a9b0a63747911a56ead3e83c1ee82ef7cfbe8d38ee8450faeef831e309a5a1aa8c34f3b6b37b24a0a8183687ce7300a06ad46b89006d6afb203a3a4d43409fe6f4b0a0e02d2213153883bca6bb079b677b2be7c666bf6f098f345cc94981f8c571b543de6624fdff0c57f948f8d4ea0850e5aab961cd082877fcc1a6d20ac94f84ae5999f0ee282f97c88f64bec69',
        'ed202ff1be1a80aa8af9424e33d54004dc09b505a4322db4b14447a16e5ff9fe927e90cb89ec1a518e75e471c3c4b292c0adb7fa478b5fa1eb89c9e714f4921d908e7dd368dfe99b733d537275798270132e32e0fdcc636aebc45d9940f80627c6e4b9d507c920e73d0620e9641ff4b46141486941d49ed3fa5eac08eb774748195c5f37ff027741fb549190a5665caae243c371699ae9afb87505518a97637c506d18392ee462f1d70537298137417a8d0f7522fc0a401109197ece8e5b8e4e817b056ff7600fe605b63632bb727e84f011f32c0e360b24433d86012443ffc5a1e9326593f643b0b414f0f5d14d3fbcfef4513e975952e1351a374c9ae34d62b723b1f7a9bd52e533936129a4a321aa1c90e77e38882663cdf1d33e37f88f34073310f69c6e5090d22f457572fd80c98c213aee0c85b35d9b7c98b2d369e47d367c7eb71dc63f21574815a97fa6943a85df540283d86ce822147cae33d9d556feb5f6d8962d88a3862545cb506732fce143d5e3ccd74cb09e028bb4ea10c7b5'
    )
    $tmp = Join-Path ([IO.Path]::GetTempPath()) ('MrClean_kur_' + [guid]::NewGuid().ToString('N'))
    try {
        Write-Host ''; Write-Host '  MrClean kurulumu' -ForegroundColor Cyan
        $api = 'https://api.github.com/repos/zeugmass/MrClean/releases/' + $(if ($Etiket) { "tags/$Etiket" } else { 'latest' })
        $rel = Invoke-RestMethod -Uri $api -UserAgent 'MrClean-Kur' -TimeoutSec 30
        if ($rel.draft -or $rel.prerelease) { throw "$($rel.tag_name) yayinlanmis bir surum degil." }
        $tag = "$($rel.tag_name)"; if ($tag -notmatch '^v\d+(\.\d+)+$') { throw "Beklenmeyen surum adi: $tag" }
        Write-Host "  Surum: $tag"
        [void](New-Item -ItemType Directory -Path $tmp)
        foreach ($ad in 'TemizlikAsistani.exe', 'SHA256SUMS.txt', 'SHA256SUMS.txt.sig') {
            $a = @($rel.assets | Where-Object { $_.name -ceq $ad })[0]
            if (-not $a) { continue }
            if ($a.browser_download_url -notmatch '^https://github\.com/zeugmass/MrClean/releases/download/') { throw "Beklenmeyen indirme adresi: $($a.browser_download_url)" }
            Write-Host "  Indiriliyor: $ad"
            Invoke-WebRequest -Uri $a.browser_download_url -OutFile (Join-Path $tmp $ad) -UseBasicParsing -UserAgent 'MrClean-Kur' -TimeoutSec 300
        }
        $hata = Test-MrCleanKurDosyalari $tmp $tag $keys
        if ($hata) { throw "$hata Kurulum yapilmadi." }
        Write-Host '  Imza ve SHA256 dogrulandi.' -ForegroundColor Green

        $exe = Join-Path $Hedef 'TemizlikAsistani.exe'
        if (Get-Process -Name 'TemizlikAsistani' -ErrorAction SilentlyContinue | Where-Object { $_.Path -eq $exe }) { throw 'MrClean acik. Kapatip komutu yeniden calistirin.' }
        [void](New-Item -ItemType Directory -Path $Hedef -Force)
        Copy-Item -LiteralPath (Join-Path $tmp 'TemizlikAsistani.exe') -Destination $exe -Force
        if ((Get-FileHash -LiteralPath $exe -Algorithm SHA256).Hash -ne (Get-FileHash -LiteralPath (Join-Path $tmp 'TemizlikAsistani.exe') -Algorithm SHA256).Hash) { throw 'Kopyalanan dosya dogrulanamadi.' }
        Write-Host "  Kuruldu: $exe"
        if (-not $KisayolYok) {
            $sh = New-Object -ComObject WScript.Shell
            foreach ($d in [Environment]::GetFolderPath('Desktop'), [Environment]::GetFolderPath('Programs')) {
                $l = $sh.CreateShortcut((Join-Path $d 'MrClean.lnk')); $l.TargetPath = $exe; $l.WorkingDirectory = $Hedef; $l.Description = 'MrClean Sistem Bakim Araci'; $l.Save()
            }
            Write-Host '  Masaustu ve Baslat menusu kisayolu olusturuldu.'
        }
        if (-not $Baslatma) { Write-Host '  MrClean aciliyor (yonetici izni ister)...'; Start-Process -FilePath $exe }
        Write-Host ''
    } catch {
        Write-Host "  HATA: $($_.Exception.Message)" -ForegroundColor Red
        Write-Host ''
    } finally { Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue }
}

if (-not $env:MRCLEAN_KUR_TEST) { Install-MrClean }
