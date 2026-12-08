# ciaGoober

Windows app that turns your DS, GBA, GB, GBC, NES and SNES ROMs into 3DS HOME Menu titles (CIA files), with banner, icon and sound.

## Download
<!-- Quick Reference -->
<table border="0">
<tbody>
<tr>
<td valign="top"><a href="https://github.com/fosterbarnes/ciaGoober/releases/download/v0.0.11/ciaGoober_v0.0.11_windows-x64.exe"><img src="https://raw.githubusercontent.com/fosterbarnes/res/main/btn/x64Installer.svg" width="180" height="auto" alt="Windows x64 installer"/></a></td>
<td valign="top"><a href="https://github.com/fosterbarnes/ciaGoober/releases/download/v0.0.11/ciaGoober_v0.0.11_windows-x64.zip"><img src="https://raw.githubusercontent.com/fosterbarnes/res/main/btn/x64Portable.svg" width="180" height="auto" alt="Windows x64 portable ZIP"/></a></td>
</tr>
</tbody>
</table>
<!-- End Quick Reference -->

## What it builds

| System | Result on the 3DS | Needs |
| --- | --- | --- |
| DS | HOME Menu forwarder that starts the game in TWiLight Menu++ | TWiLight Menu++ on the SD card; ciaGoober installs its forwarder receivers |
| GBA | Native Virtual Console title (AGB_FIRM) | Nothing: the template downloads on first build. Offline, import a decrypted GBA Virtual Console title as donor |
| GB, GBC | Virtual Console title on Nintendo's Game Boy emulator | A decrypted GBC Virtual Console title you own, imported once as donor |
| NES | Virtual Console title on Nintendo's NES emulator | A decrypted NES Virtual Console title you own, imported once as donor |
| SNES | Virtual Console title, New 3DS and New 2DS only | A decrypted New 3DS SNES Virtual Console title you own, imported once as donor |

Donor titles are never bundled or downloaded. Dump them with GodMode9 "Build CIA (standard)"; `.legit.cia` dumps are encrypted and do not import.

## Features

- One tab per system. Point Settings at one PC ROM folder and each tab's Scan finds its games in any folder layout.
- Auto-Fill pulls banner and icon art from LaunchBox; pick another LaunchBox image, use your own file, and crop either. DS games can also use the icon stored in the ROM. The previews are exactly what goes into the CIA.
- Default boot sound per system, or your own WAV or OGG.
- Build one game or all of them at once. A rebuild replaces the same CIA, and each game keeps its title ID, so reinstalling never makes a duplicate.
- DS games find their ROM on the inserted SD card by content, whatever its name or folder, and offer to copy missing ROMs onto the card.
- SNES games with DSP-1, DSP-2 or Cx4 chips build too; games with chips the emulator cannot run are refused with the reason.

## Requirements

- Windows x64
- [.NET 10 Desktop Runtime](https://dotnet.microsoft.com/download/dotnet/10.0)
- A 3DS with custom firmware to install the CIAs

## Credit

- [YANBF](https://github.com/YANBForwarder/YANBF) (GPL-2.0): DS forwarder, modified to launch TWiLight Menu++ ([modified source](https://github.com/fosterbarnes/YANBF/tree/ciaGoober))
- [TWiLight Menu++](https://github.com/DS-Homebrew/TWiLightMenu) (GPL-3.0): DS game launcher, modified forwarder receivers ([modified source](https://github.com/fosterbarnes/TWiLightMenu/tree/ciaGoober))
- [bannertool](https://github.com/Epicpkmn11/bannertool) (MIT) and [makerom](https://github.com/3DSGuy/Project_CTR) (MIT): banner and CIA building
- [LaunchBox Games Database](https://gamesdb.launchbox-app.com/): game art
