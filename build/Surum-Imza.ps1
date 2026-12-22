# =========================================================
# MRCLEAN - SÜRÜM İMZALAMA (yalnız geliştirici bilgisayarında)
# =========================================================
#   .\build\Surum-Imza.ps1 -AnahtarOlustur     bir kez: asıl + yedek anahtar
#   .\build\Surum-Imza.ps1 -ParolaDene         parolaları dene; hiçbir şeyi değiştirmez
#   .\build\Surum-Imza.ps1                     AppVersion'daki sürümün taslağını denetle, imzala, yayınla
#   .\build\Surum-Imza.ps1 -Etiket v2.0.11     belirli bir etiket
#   .\build\Surum-Imza.ps1 -Yedek              yedek anahtarla imzala
# "running scripts is disabled" hatası çıkarsa: powershell -NoProfile -ExecutionPolicy Bypass -File .\build\Surum-Imza.ps1
#
# Gizli anahtarlar: %USERPROFILE%\MrClean-Imza\*.anahtar (parolayla şifreli: PBKDF2-SHA256, AES-256, HMAC).
# GitHub'a yüklenmez. Programın içinde yalnız açık anahtarlar vardır ($global:UpdatePublicKeys).
param(
    [switch]$AnahtarOlustur,
    [switch]$ParolaDene,
    [string]$Etiket,
    [switch]$Yedek,
    [string]$AnahtarKlasoru = (Join-Path $env:USERPROFILE 'MrClean-Imza')
)
$ErrorActionPreference = 'Stop'
$Kok = Split-Path -Parent $PSScriptRoot   # depo kökü

function ConvertTo-Hex([byte[]]$B) { [BitConverter]::ToString($B).Replace('-', '').ToLowerInvariant() }
function ConvertFrom-Hex([string]$H) { $b = New-Object byte[] ($H.Length / 2); for ($i = 0; $i -lt $b.Length; $i++) { $b[$i] = [Convert]::ToByte($H.Substring($i * 2, 2), 16) }; , $b }
# Parola penceresi: yapıştırma çalışır, "Göster" ile yazılan görülür. -Yeni: iki kutu ve kural denetimi. İptal = hata
function Read-Parola([string]$Baslik, [switch]$Yeni) {
    Add-Type -AssemblyName System.Windows.Forms, System.Drawing
    $f = New-Object Windows.Forms.Form; $f.Text = 'MrClean imza anahtarı'; $f.FormBorderStyle = 'FixedDialog'; $f.MaximizeBox = $false; $f.MinimizeBox = $false
    $f.StartPosition = 'CenterScreen'; $f.TopMost = $true; $f.Font = New-Object Drawing.Font 'Segoe UI', 10; $f.ClientSize = New-Object Drawing.Size 440, $(if ($Yeni) { 250 } else { 170 })
    $ekle = { param($tur, $metin, $x, $y, $w, $h) $c = New-Object "Windows.Forms.$tur"; $c.Text = $metin; $c.SetBounds($x, $y, $w, $h); $f.Controls.Add($c); $c }
    [void](& $ekle 'Label' $Baslik 16 14 408 24)
    $t1 = & $ekle 'TextBox' '' 16 42 408 28; $t1.Name = 't1'; $t1.UseSystemPasswordChar = $true; $y = 78; $t2 = $null
    if ($Yeni) { [void](& $ekle 'Label' 'Aynı parola, yeniden' 16 78 408 24); $t2 = & $ekle 'TextBox' '' 16 106 408 28; $t2.Name = 't2'; $t2.UseSystemPasswordChar = $true; $y = 142 }
    $g = & $ekle 'CheckBox' 'Göster' 16 $y 120 26; $g.Name = 'goster'
    $d = & $ekle 'Label' '' 16 ($y + 28) 408 24; $d.Name = 'durum'
    $ok = & $ekle 'Button' 'Tamam' 224 ($y + 58) 96 32; $ok.Name = 'tamam'; $ok.DialogResult = 'OK'; $ip = & $ekle 'Button' 'İptal' 328 ($y + 58) 96 32; $ip.DialogResult = 'Cancel'
    $f.AcceptButton = $ok; $f.CancelButton = $ip
    $bak = {
        $a = $t1.Text
        $m = if (-not $a) { ' ' } elseif ($a -cne $a.Trim()) { 'Başında ya da sonunda boşluk var.' } elseif ($Yeni -and $a.Length -lt 12) { "En az 12 karakter olmalı (şimdi $($a.Length))." } elseif ($Yeni -and $a -cne $t2.Text) { 'İki parola aynı değil.' } else { '' }
        $ok.Enabled = -not $m; $d.Text = $(if ($m) { $m } elseif ($Yeni) { "Uygun: $($a.Length) karakter, ikisi aynı." } else { '' }); $d.ForeColor = $(if ($m) { [Drawing.Color]::Firebrick } else { [Drawing.Color]::Green })
    }
    $t1.Add_TextChanged($bak); if ($t2) { $t2.Add_TextChanged($bak) }; & $bak
    $g.Add_CheckedChanged({ $t1.UseSystemPasswordChar = -not $g.Checked; if ($t2) { $t2.UseSystemPasswordChar = -not $g.Checked } })
    $f.Add_Shown({ $f.Activate(); [void]$t1.Focus() })
    try {
        if ($f.ShowDialog() -ne 'OK') { throw 'Parola girişi iptal edildi.' }
        $s = New-Object Security.SecureString; foreach ($ch in $t1.Text.ToCharArray()) { $s.AppendChar($ch) }; return $s
    } finally { $f.Dispose() }
}
function ConvertFrom-Parola([Security.SecureString]$P) {
    $x = [Runtime.InteropServices.Marshal]::SecureStringToGlobalAllocUnicode($P)
    try { [Runtime.InteropServices.Marshal]::PtrToStringUni($x) } finally { [Runtime.InteropServices.Marshal]::ZeroFreeGlobalAllocUnicode($x) }
}
# 64 bayt: ilk 32 AES, son 32 HMAC
function Get-TuretilenAnahtar([Security.SecureString]$P, [byte[]]$Tuz, [int]$Tur) {
    $k = New-Object Security.Cryptography.Rfc2898DeriveBytes (ConvertFrom-Parola $P), $Tuz, $Tur, ([Security.Cryptography.HashAlgorithmName]::SHA256)
    try { , $k.GetBytes(64) } finally { $k.Dispose() }
}
function Save-GizliAnahtar([string]$Yol, [string]$Xml, [Security.SecureString]$P) {
    $rng = New-Object Security.Cryptography.RNGCryptoServiceProvider; $tuz = New-Object byte[] 16; $rng.GetBytes($tuz); $tur = 600000
    $k = Get-TuretilenAnahtar $P $tuz $tur
    $aes = New-Object Security.Cryptography.AesCryptoServiceProvider; $aes.Key = [byte[]]$k[0..31]; $aes.GenerateIV()
    $d = [Text.Encoding]::UTF8.GetBytes($Xml); $c = $aes.CreateEncryptor().TransformFinalBlock($d, 0, $d.Length)
    $h = New-Object Security.Cryptography.HMACSHA256 (, [byte[]]$k[32..63])
    $mac = $h.ComputeHash([byte[]]($tuz + $aes.IV + $c))
    [IO.File]::WriteAllLines($Yol, [string[]]@('MrClean-Imza-Anahtari 1', "$tur", (ConvertTo-Hex $tuz), (ConvertTo-Hex $aes.IV), (ConvertTo-Hex $c), (ConvertTo-Hex $mac)))
}
function Open-GizliAnahtar([string]$Yol, [Security.SecureString]$P) {
    $s = [IO.File]::ReadAllLines($Yol); if ($s.Count -lt 6 -or $s[0] -ne 'MrClean-Imza-Anahtari 1') { throw "Anahtar dosyası tanınmadı: $Yol" }
    $tuz = ConvertFrom-Hex $s[2]; $iv = ConvertFrom-Hex $s[3]; $c = ConvertFrom-Hex $s[4]
    $k = Get-TuretilenAnahtar $P $tuz ([int]$s[1])
    $h = New-Object Security.Cryptography.HMACSHA256 (, [byte[]]$k[32..63])
    if ((ConvertTo-Hex $h.ComputeHash([byte[]]($tuz + $iv + $c))) -ne $s[5]) { throw 'Parola yanlış ya da anahtar dosyası bozuk.' }
    $aes = New-Object Security.Cryptography.AesCryptoServiceProvider; $aes.Key = [byte[]]$k[0..31]; $aes.IV = $iv
    $rsa = New-Object Security.Cryptography.RSACng
    $rsa.FromXmlString([Text.Encoding]::UTF8.GetString($aes.CreateDecryptor().TransformFinalBlock($c, 0, $c.Length)))
    return $rsa
}
function New-ImzaAnahtarlari {
    if (Test-Path $AnahtarKlasoru) { if (Get-ChildItem $AnahtarKlasoru -Filter *.anahtar) { throw "Anahtar zaten var: $AnahtarKlasoru. Üzerine yazılmadı: anahtar değişirse eski sürümler yeni güncellemeleri kuramaz." } }
    else { [void](New-Item -ItemType Directory $AnahtarKlasoru) }
    $acik = @(); $yazilan = @()
    try {
        foreach ($ad in 'asil', 'yedek') {
            Write-Host "`n$($ad.ToUpperInvariant()) anahtar" -ForegroundColor Cyan
            $p = Read-Parola "$($ad.ToUpperInvariant()) anahtar için parola (en az 12 karakter)" -Yeni
            $rsa = New-Object Security.Cryptography.RSACng 3072; $yol = Join-Path $AnahtarKlasoru "$ad.anahtar"; $yazilan += $yol
            Save-GizliAnahtar $yol $rsa.ToXmlString($true) $p
            # Yazılan dosya gerçekten açılıyor mu?
            $m = ConvertTo-Hex (Open-GizliAnahtar $yol $p).ExportParameters($false).Modulus
            if ($m -ne (ConvertTo-Hex $rsa.ExportParameters($false).Modulus)) { throw "Anahtar geri okunamadı: $yol" }
            $acik += $m; Write-Host "  Yazıldı ve geri okundu: $yol" -ForegroundColor Green
        }
    } catch { $yazilan | Where-Object { Test-Path $_ } | Remove-Item -Force; throw }   # yarım kalan çift bırakılmaz (yalnız bu çalıştırmanın dosyaları)
    [IO.File]::WriteAllLines((Join-Path $Kok 'imza_acik_anahtarlar.txt'), [string[]]$acik)
    Write-Host "`nŞimdi:" -ForegroundColor Cyan
    Write-Host "  1. $AnahtarKlasoru klasörünü bir USB belleğe kopyalayın."
    Write-Host '  2. Parolaları bilgisayardan ayrı bir yerde saklayın. Parola unutulursa anahtar açılamaz.'
    Write-Host '  3. Açık anahtarlar imza_acik_anahtarlar.txt dosyasında (gizli değil); programa eklenecek.'
}
function Test-Parolalar {
    foreach ($ad in 'asil', 'yedek') {
        $yol = Join-Path $AnahtarKlasoru "$ad.anahtar"; if (-not (Test-Path $yol)) { throw "Anahtar yok: $yol" }
        $p = Read-Parola "$($ad.ToUpperInvariant()) anahtarın parolası"
        try {
            $m = ConvertTo-Hex (Open-GizliAnahtar $yol $p).ExportParameters($false).Modulus; Write-Host "  $($ad.ToUpperInvariant()): parola doğru." -ForegroundColor Green
            if ([IO.File]::ReadAllText((Join-Path $Kok 'TemizlikAsistani.ps1')).Contains("'$m'")) { Write-Host '    Bu anahtar programa ekli.' -ForegroundColor Green } else { Write-Host '    Bu anahtar programda YOK.' -ForegroundColor Yellow }
        }
        catch { Write-Host "  $($ad.ToUpperInvariant()): $($_.Exception.Message)" -ForegroundColor Red }
    }
}
function Get-EtiketKaynagi([string]$E) {
    $pi = New-Object Diagnostics.ProcessStartInfo 'git', "show refs/tags/${E}:TemizlikAsistani.ps1"
    $pi.WorkingDirectory = $Kok; $pi.RedirectStandardOutput = $true; $pi.UseShellExecute = $false
    $p = [Diagnostics.Process]::Start($pi); $m = New-Object IO.MemoryStream; $p.StandardOutput.BaseStream.CopyTo($m); $p.WaitForExit()
    if ($p.ExitCode) { throw "Etiket bu klasörde yok: $E" }
    return (ConvertTo-KaynakMetni $m.ToArray())
}
function ConvertTo-KaynakMetni([byte[]]$B) { [Text.Encoding]::UTF8.GetString($B).TrimStart([char]0xFEFF).Replace("`r`n", "`n").TrimEnd() }
# PS2EXE betiği EXE'ye kaynak olarak gömer; EXE ÇALIŞTIRILMADAN okunur. Ayrı süreçte: aynı pencerede ikinci kez yüklenemez
function Get-ExeKaynagi([string]$Exe) {
    $cikti = "$Exe.kaynak"; $env:MRC_IMZA_EXE = $Exe; $env:MRC_IMZA_CIKTI = $cikti
    try {
        powershell.exe -NoProfile -NonInteractive -Command '$a = [Reflection.Assembly]::ReflectionOnlyLoad([IO.File]::ReadAllBytes($env:MRC_IMZA_EXE)); $s = $a.GetManifestResourceStream(''TemizlikAsistani.ps1''); if ($s) { $f = [IO.File]::Create($env:MRC_IMZA_CIKTI); $s.CopyTo($f); $f.Close() }'
        if (-not (Test-Path -LiteralPath $cikti)) { throw 'EXE içinde TemizlikAsistani.ps1 bulunamadı. İMZALANMADI.' }
        return (ConvertTo-KaynakMetni ([IO.File]::ReadAllBytes($cikti)))
    } finally { Remove-Item Env:MRC_IMZA_EXE, Env:MRC_IMZA_CIKTI -ErrorAction SilentlyContinue; Remove-Item -LiteralPath $cikti -Force -ErrorAction SilentlyContinue }
}
# İndirilen dosyaları etiketteki kaynakla karşılaştırır; uyumsuzlukta durur. Döner: programın kendi denetimi için kaynak ayrıştırması
function Test-SurumDosyalari([string]$Klasor, [string]$Kaynak, [string]$E) {
    $v = [regex]::Match($Kaynak, '\$global:AppVersion\s*=\s*"([^"]+)"').Groups[1].Value
    if ("v$v" -cne $E) { throw "AppVersion ($v) etiketle ($E) uyuşmuyor." }
    $liste = @{}; foreach ($l in [IO.File]::ReadAllLines((Join-Path $Klasor 'SHA256SUMS.txt'))) { if ($l -match '^([0-9a-fA-F]{64})\s+(.+)$') { $liste[$Matches[2].Trim()] = $Matches[1] } }
    foreach ($f in 'TemizlikAsistani.exe', 'TemizlikAsistani.ps1') {
        if (-not $liste.ContainsKey($f)) { throw "SHA256SUMS.txt içinde $f yok." }
        if ((Get-FileHash -LiteralPath (Join-Path $Klasor $f) -Algorithm SHA256).Hash -ne $liste[$f]) { throw "$f özeti SHA256SUMS.txt ile uyuşmuyor." }
    }
    if ((ConvertTo-KaynakMetni ([IO.File]::ReadAllBytes((Join-Path $Klasor 'TemizlikAsistani.ps1')))) -cne $Kaynak) { throw 'Sürümdeki TemizlikAsistani.ps1, git etiketindekiyle aynı değil. İMZALANMADI.' }
    if ((Get-ExeKaynagi (Join-Path $Klasor 'TemizlikAsistani.exe')) -cne $Kaynak) { throw 'EXE içindeki betik, git etiketindekiyle aynı değil. İMZALANMADI.' }
    Write-Host '  Özetler tuttu; PS1 ve EXE içindeki betik git etiketiyle aynı.' -ForegroundColor Green
}
function Write-SurumImzasi([string]$Klasor, [string]$Kaynak, [string]$E, $Rsa) {
    $sums = [IO.File]::ReadAllBytes((Join-Path $Klasor 'SHA256SUMS.txt'))
    $veri = [byte[]]([Text.Encoding]::UTF8.GetBytes("MrClean-update-v1`n$E`n") + $sums)
    $imza = ConvertTo-Hex $Rsa.SignData($veri, [Security.Cryptography.HashAlgorithmName]::SHA256, [Security.Cryptography.RSASignaturePadding]::Pkcs1)
    # Doğrulama, sürümün kendi fonksiyonu ve kendi anahtarlarıyla: program bu imzayı gerçekten kabul edecek mi?
    $ast = [Management.Automation.Language.Parser]::ParseInput($Kaynak, [ref]$null, [ref]$null)
    $fn = $ast.Find({ param($n) $n -is [Management.Automation.Language.FunctionDefinitionAst] -and $n.Name -eq 'Test-MrCleanUpdateSignature' }, $true)
    if (-not $fn) { throw "$E imza denetimi içermiyor (eski sürüm)." }
    . ([scriptblock]::Create($fn.Extent.Text))
    $keys = @([regex]::Matches([regex]::Match($Kaynak, '(?s)\$global:UpdatePublicKeys = @\((.*?)\)').Groups[1].Value, '[0-9a-f]{768}') | ForEach-Object { $_.Value })
    if (-not (Test-MrCleanUpdateSignature $sums $imza $E $keys)) { throw 'İmza, sürümün içindeki açık anahtarlarla doğrulanmadı. Yanlış anahtar mı?' }
    $yol = Join-Path $Klasor 'SHA256SUMS.txt.sig'; [IO.File]::WriteAllText($yol, $imza)
    Write-Host '  İmzalandı; programın kendi denetimi imzayı kabul etti.' -ForegroundColor Green
    return $yol
}
function Invoke-Gh([string[]]$A) { $o = & gh @A; if ($LASTEXITCODE) { throw "gh $($A[0..1] -join ' ') başarısız (kod $LASTEXITCODE)." }; return $o }

function Publish-ImzaliSurum {
    if (-not $Etiket) { $Etiket = 'v' + [regex]::Match([IO.File]::ReadAllText((Join-Path $Kok 'TemizlikAsistani.ps1')), '\$global:AppVersion\s*=\s*"([^"]+)"').Groups[1].Value }
    if ($Etiket -notmatch '^v\d+(\.\d+)+$') { throw "Etiket biçimi geçersiz: $Etiket" }
    $anahtar = Join-Path $AnahtarKlasoru $(if ($Yedek) { 'yedek.anahtar' } else { 'asil.anahtar' })
    if (-not (Test-Path $anahtar)) { throw "Anahtar yok: $anahtar" }
    Write-Host "Sürüm: $Etiket" -ForegroundColor Cyan
    $kaynak = Get-EtiketKaynagi $Etiket
    $rel = (Invoke-Gh @('release', 'view', $Etiket, '--repo', 'zeugmass/MrClean', '--json', 'isDraft,url')) -join '' | ConvertFrom-Json
    $k = Join-Path ([IO.Path]::GetTempPath()) ('mrclean_imza_' + [guid]::NewGuid().ToString('N')); [void](New-Item -ItemType Directory $k)
    try {
        Write-Host '  Dosyalar indiriliyor...'
        [void](Invoke-Gh @('release', 'download', $Etiket, '--repo', 'zeugmass/MrClean', '--dir', $k, '--pattern', 'TemizlikAsistani.*', '--pattern', 'SHA256SUMS.txt'))
        Test-SurumDosyalari $k $kaynak $Etiket
        $rsa = Open-GizliAnahtar $anahtar (Read-Parola '  Anahtar parolası')
        $sig = Write-SurumImzasi $k $kaynak $Etiket $rsa
        if ((Read-Host "  $Etiket imzası yüklensin$(if ($rel.isDraft) { ' ve sürüm YAYINLANSIN' }) mı? (evet)") -ne 'evet') { Write-Host '  Yapılmadı; GitHub değişmedi.' -ForegroundColor Yellow; return }
        [void](Invoke-Gh @('release', 'upload', $Etiket, $sig, '--repo', 'zeugmass/MrClean', '--clobber'))
        if ($rel.isDraft) { [void](Invoke-Gh @('release', 'edit', $Etiket, '--repo', 'zeugmass/MrClean', '--draft=false', '--latest')) }
        Write-Host "  Tamam: https://github.com/zeugmass/MrClean/releases/tag/$Etiket" -ForegroundColor Green
    } finally { Remove-Item -LiteralPath $k -Recurse -Force -ErrorAction SilentlyContinue }
}

try { if ($AnahtarOlustur) { New-ImzaAnahtarlari } elseif ($ParolaDene) { Test-Parolalar } else { Publish-ImzaliSurum } }
catch { Write-Host "`nHATA: $($_.Exception.Message)" -ForegroundColor Red; exit 1 }
