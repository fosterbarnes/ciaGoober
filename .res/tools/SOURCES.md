# Bundled tools

Copied 2026-10-27 from the `nds` workspace (`C:\Users\Foster\Documents\GitHub\nds`). The app copies
this folder to `tools\` beside `ciaGoober.exe`.

| File | SHA-256 | Origin |
| --- | --- | --- |
| `bannertool.exe` | `4AE03C7D6ED6649582288281BCF06F6587E5A60DA49A0B4B78544DDF6D7568E6` | bannertool v1.2.2 release, from `nds\YANBF\generator` |
| `makerom.exe` | `EC19388004052689564103CE2339AD852A6182B6BD2A814937428C67DE163E34` | makerom v0.18 release, from `nds\YANBF\generator` |
| `forwarder.elf` | `E2AFBB8A7C4C5D356ECD2D48D9AB147A2C37EF05D20181D7068908B117C34E9A` | Modified YANBF forwarder, built from `nds\YANBF\forwarder` |
| `build-cia.rsf` | `72E97E56D41C846BD8E1012AB9C8959A189329EF755798253CB6D47970CC21FB` | `nds\YANBF\generator\data` |

`forwarder.elf` is identical in `YANBF\forwarder`, `YANBF\generator\data` and the
`publish\yanbfWindowsThemed` package. Its source is the `ciaGoober` branch of the YANBF fork
(https://github.com/fosterbarnes/YANBF/tree/ciaGoober), commit `1deca88`: upstream
`bcd13c73469fab5777b60b94bd46ece5dba6ce7a` plus the `forwarder/source/main.c` changes
(`aptSetChainloader` launch of TWiLight). Rebuild it with the MSYS2 command in the nds README,
then update this table.

## Licenses

| File | License | Source |
| --- | --- | --- |
| `bannertool.exe` | MIT | https://github.com/Epicpkmn11/bannertool (v1.2.2 release) |
| `makerom.exe` | MIT | https://github.com/3DSGuy/Project_CTR (`makerom/LICENSE`) |
| `forwarder.elf`, `build-cia.rsf` | GPL-2.0 | https://github.com/fosterbarnes/YANBF/tree/ciaGoober (modified; upstream https://github.com/YANBForwarder/YANBF) |
