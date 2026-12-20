# Lustral compatibility patch for OPERATOR

**All credit for the Lustral mod loader goes to [LustralTeam and its contributors](https://github.com/LustralTeam/Lustral).**

An unofficial fix for **Lustral v0.1.0** on Windows x64 (IL2CPP). The December 19 update of OPERATOR introduced Unity metadata v112. This patch updates the reader that Lustral uses when preparing the game.

For OPERATOR Steam build **27537418**. Other builds are unverified. If your mods already work or you use a newer loader, skip both downloads.

## Choose one download

| Your setup | Download |
| --- | --- |
| Fresh install with no mod loader | [Lustral v0.1.0 with patch v0.0.1 and an empty Mods folder (ZIP)](https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/download/bundle-v0.0.1/Lustral-v0.1.0-OPERATOR-Patch-v0.0.1.zip) |
| Lustral v0.1.0 already installed with the metadata 112 error | [Standalone patch v0.0.1 (ZIP)](https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/download/v0.0.1/Lustral-Compatibility-Patch-for-OPERATOR-v0.0.1.zip) |

## Fresh install

1. Close OPERATOR. In your Steam **Library**, select **OPERATOR** and click the gear icon. Choose **Manage → Browse local files**.
2. Extract the bundle. Copy **Lustral**, **Mods** and **winhttp.dll** into the folder containing **OPERATOR.exe**. If a loader or `winhttp.dll` is already there, identify it before replacing anything. Keep any existing mods.
3. Install your mods in **Mods** before the first launch. For PvE Trainer, download it separately and copy the entire **pve.trainer** folder into **Mods**. You should see `OPERATOR\Mods\pve.trainer\mod.toml`.
4. Launch through Steam with mods enabled. Let Lustral finish setup. The bundle already includes the patch.

To remove the loader, close the game and move the bundle's `Lustral` folder and `winhttp.dll` outside the game folder. Keep your `Mods` folder and settings.

[Bundle release](https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/tag/bundle-v0.0.1) · [SHA-256 checksums](https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/download/bundle-v0.0.1/SHA256SUMS.txt) · [Corresponding source ZIP](https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/download/bundle-v0.0.1/Source-Lustral-v0.1.0-OPERATOR-Patch-v0.0.1.zip)

## Standalone patch for existing installations

Use the standalone patch only if `Lustral\Logs\latest.log` reports the following error.

```text
Unsupported metadata version found! We support 23-108, got 112
```

1. Check that [Lustral v0.1.0](https://github.com/LustralTeam/Lustral/releases/tag/v0.1.0) is installed. Close OPERATOR.
2. Open the [v0.0.1 release](https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/tag/v0.0.1). Under **Assets**, download **Lustral-Compatibility-Patch-for-OPERATOR-v0.0.1.zip**. The automatic source archives contain no DLL.
3. In Steam, right-click OPERATOR and select **Manage → Browse local files**. Open `Lustral\generator`.
4. Back up the original `LibCpp2IL.dll` outside the game folder. If it is missing or differs from the original hash below, stop and check the loader version.
5. Extract the ZIP. Replace **only** `Lustral\generator\LibCpp2IL.dll`. Launch through Steam and let Lustral finish preparing the game.

Check `Lustral\Logs\latest.log` to confirm that the metadata error is gone. The patch leaves your game files, installed mods and settings alone.

### Restore the original reader

Close the game and restore your backup to `Lustral\generator`. This also restores the original reader's version limit. When upgrading Lustral, keep the DLL supplied with the new loader.

## Verify the DLL

Run `Get-FileHash .\LibCpp2IL.dll -Algorithm SHA256` in PowerShell from the folder containing the DLL.

| File | SHA-256 |
| --- | --- |
| Original in Lustral v0.1.0 | `6DA3F331D55565A1F45ED69F49A9109AABDE677DD3229641C7E49235573DBA79` |
| Patched reader | `FA4B871E8E413005B8D7297060000C24DE6B5BC1BFEF09902758D9B0857F0079` |

## Open source and reuse

You can use, study, modify and redistribute the packaging script and original bundle documentation under the **GNU Lesser General Public License, version 3** (LGPL-3.0-only). See [COPYING.LESSER](COPYING.LESSER) and [COPYING](COPYING). Preserve applicable copyright and license notices, mark changes with their dates and make the corresponding source available when distributing LGPL binaries. The [source ZIP](https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/download/bundle-v0.0.1/Source-Lustral-v0.1.0-OPERATOR-Patch-v0.0.1.zip) contains the upstream source trees, patched reader and build instructions.

## Credits

[LustralTeam](https://github.com/LustralTeam/Lustral) created Lustral. The bundle preserves the LGPL v3 terms for Lustral and [Il2CppInterop](https://github.com/BepInEx/Il2CppInterop/pull/238), along with all upstream third-party notices. See the [credits and licenses](bundle/README.txt) and [bundle build instructions](bundle/BUILD.md).

The standalone patch applies [glockyco's metadata v112 change](https://github.com/SamboyCoding/Cpp2IL/pull/636) to [AssetRipper.LibCpp2IL 1.0.9](https://github.com/AssetRipper/Cpp2IL/tree/291ce6cb95e9cbe661831c53d5ed8fff833d8318). Credit for that library goes to Sam Byass (Samboy063), AssetRipper and the Cpp2IL contributors. See the reader's [build instructions](BUILD.md) and [MIT license](LICENSE).

This is an independent community build. It is unaffiliated with Lustral Team, the Cpp2IL maintainers and Vector Interactive.
