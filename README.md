# Lustral compatibility patch for OPERATOR

An unofficial fix for **Lustral v0.1.0** on Windows x64 (IL2CPP). The December 19 update of OPERATOR introduced Unity metadata v112. This patch updates the reader that Lustral uses when preparing the game.

**Use it only if** `Lustral\Logs\latest.log` reports the following error.

```text
Unsupported metadata version found! We support 23-108, got 112
```

If Lustral already works or you have a newer loader, skip this patch. Tested with OPERATOR Steam build **27537418**. Other builds are unverified.

## Download and install

1. Check that [Lustral v0.1.0](https://github.com/LustralTeam/Lustral/releases/tag/v0.1.0) is installed. Close OPERATOR.
2. Open the [v0.0.1 release](https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/tag/v0.0.1). Under **Assets**, download **Lustral-Compatibility-Patch-for-OPERATOR-v0.0.1.zip**. The automatic source archives contain no DLL.
3. In Steam, right-click OPERATOR and select **Manage → Browse local files**. Open `Lustral\generator`.
4. Back up the original `LibCpp2IL.dll` outside the game folder. If it is missing or differs from the original hash below, stop and check the loader version.
5. Extract the ZIP. Replace **only** `Lustral\generator\LibCpp2IL.dll`. Launch through Steam and let Lustral finish preparing the game.

Check `Lustral\Logs\latest.log` to confirm that the metadata error is gone. The patch leaves your game files, installed mods and settings alone.

## Restore the original

Close the game and restore your backup to `Lustral\generator`. This also restores the original reader's version limit. When upgrading Lustral, keep the DLL supplied with the new loader.

## Verify the DLL

Run `Get-FileHash .\LibCpp2IL.dll -Algorithm SHA256` in PowerShell from the folder containing the DLL.

| File | SHA-256 |
| --- | --- |
| Original in Lustral v0.1.0 | `6DA3F331D55565A1F45ED69F49A9109AABDE677DD3229641C7E49235573DBA79` |
| Patched reader | `FA4B871E8E413005B8D7297060000C24DE6B5BC1BFEF09902758D9B0857F0079` |

## Source and credits

This build applies [glockyco's metadata v112 change](https://github.com/SamboyCoding/Cpp2IL/pull/636) to [AssetRipper.LibCpp2IL 1.0.9](https://github.com/AssetRipper/Cpp2IL/tree/291ce6cb95e9cbe661831c53d5ed8fff833d8318). The original patch, [build instructions](BUILD.md) and [MIT license](LICENSE) are included here.

This is an independent community build. It is unaffiliated with Lustral Team, the Cpp2IL maintainers and Vector Interactive.
