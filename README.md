<div align="center">

<img src="docs/images/logo.png" alt="MrClean logo" width="88">

# MrClean

**Clean, repair and tune Windows 10 / 11, and measure whether it helped.**

[![Latest release](https://img.shields.io/github/v/release/zeugmass/MrClean?label=release&color=4C8DFF)](https://github.com/zeugmass/MrClean/releases/latest)
[![Downloads](https://img.shields.io/github/downloads/zeugmass/MrClean/total?color=4C8DFF)](https://github.com/zeugmass/MrClean/releases)
![Windows 10 / 11](https://img.shields.io/badge/Windows-10%20%2F%2011-4C8DFF)

English · [Türkçe](README.tr.md)

</div>

![MrClean, Tools page](docs/images/tools-en.png)

## Install

Open PowerShell (no administrator rights needed) and run:

```powershell
irm https://raw.githubusercontent.com/zeugmass/MrClean/main/Kur.ps1 | iex
```

[The script](Kur.ps1) downloads the latest release and checks its signature and SHA-256 hash. If either check fails, nothing is installed. Run the same command again to update.

You can also download `TemizlikAsistani.exe` from the [latest release](https://github.com/zeugmass/MrClean/releases/latest) and run it. No installation is needed.

> [!IMPORTANT]
> MrClean changes system settings and runs as administrator. Read a setting's description and risk label before you apply it, and create a restore point first (Settings).

## Features

| Section | What it does |
|---|---|
| **Tweaks** | 200+ Windows settings for privacy, telemetry, updates, network, audio and gaming. Each one shows its current state on your PC, a description and a risk label. |
| **Cleanup** | Browser, app and system leftovers. You see what will be removed, and how much space it frees, before anything is deleted. |
| **Repair** | SFC, DISM, network and DNS reset with one click. |
| **Measure** | Game sessions (FPS, 1% lows, stutters), DPC / ISR latency by driver, processor load, RAM latency and speed, network quality under load, timer resolution. |
| **Winget** | Update, remove and batch-install apps. |
| **Startup** | See and turn off programs and tasks that start with Windows. |
| **Analysis** | Largest files and folders, and app and system crashes with their likely cause. |
| **Undo** | Activity history with the last 100 actions, to undo one by one or in bulk. |

The interface is available in English, Turkish and French.

## FAQ

<details>
<summary><b>Windows says "Windows protected your PC"</b></summary>
<br>

The EXE has no Windows code-signing certificate, so SmartScreen may warn about files downloaded with a browser. Choose **More info > Run anyway**. You can check the file first:

```powershell
Get-FileHash .\TemizlikAsistani.exe -Algorithm SHA256
```

The result must match the value in `SHA256SUMS.txt` of the same release.
</details>

<details>
<summary><b>MrClean sometimes takes about 10 seconds to start</b></summary>
<br>

Microsoft Defender can hold a program it does not know yet while it checks it online. This mostly affects the first start of a new version.
</details>

<details>
<summary><b>How are updates protected?</b></summary>
<br>

The hash list of every release since v2.0.11 is signed with an RSA-3072 key that is not stored on GitHub. MrClean refuses an update if the signature or the hash does not match.
</details>

<details>
<summary><b>Where does MrClean keep its data?</b></summary>
<br>

In `%APPDATA%\MrClean`: settings, history and logs.
</details>

## Development

MrClean is written in PowerShell 5.1 and WPF. See [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md) for building and releasing, and [CHANGELOG.md](CHANGELOG.md) for version history (both in Turkish).

Found a problem? [Open an issue](https://github.com/zeugmass/MrClean/issues) and attach the Diagnostic Report from the Tools page. Check its contents before you share it.

## Credits

- Cleanup rules: [Winapp2.ini](https://github.com/MoscaDotTo/Winapp2), downloaded at run time
- Interface font: [Inter](https://rsms.me/inter/), [SIL Open Font License 1.1](licenses/Inter-OFL.txt)

## License

Copyright (C) 2026 zeugmass. MrClean is licensed under the [GNU General Public License v3.0](LICENSE). The Inter font and the Winapp2.ini rules keep their own licenses.
