# Build the OPERATOR bundle

All credit for the Lustral mod loader goes to [LustralTeam and its contributors](https://github.com/LustralTeam/Lustral). The bundle scripts and original bundle documentation are open source under LGPL-3.0-only. See `COPYING.LESSER` and `COPYING` at the archive root. Upstream components retain their respective licenses.

Download the [corresponding source ZIP](https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/download/bundle-v0.0.1/Source-Lustral-v0.1.0-OPERATOR-Patch-v0.0.1.zip) and extract it to a short path on Windows. Run the commands from the extracted directory. This archive includes the upstream source trees in addition to the scripts in this repository.

## Recreate the player ZIP

Use Python 3.10 or newer and put these two release files beside the `bundle` directory.

- [LustralTeam's Windows x64 IL2CPP loader v0.1.0](https://github.com/LustralTeam/Lustral/releases/download/v0.1.0/lustral-win-x64-il2cpp.zip)
- [Standalone OPERATOR patch v0.0.1](https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/download/v0.0.1/Lustral-Compatibility-Patch-for-OPERATOR-v0.0.1.zip)

```powershell
python .\bundle\package.py .\lustral-win-x64-il2cpp.zip .\Lustral-Compatibility-Patch-for-OPERATOR-v0.0.1.zip .\out
```

The script checks both SHA-256 hashes and the patched DLL. It replaces only `Lustral/generator/LibCpp2IL.dll`, adds the notices under `Lustral/OPERATOR-Patch` and records an empty `Mods/` directory. Use a new output folder for each run. The release checksums cover the player ZIP and this source archive. Compression library versions can affect the ZIP digest.

## Rebuild the changed component

The `reader/LibCpp2IL` tree includes [glockyco's change](https://github.com/SamboyCoding/Cpp2IL/pull/636) at `984832ed48308c678f86d022646b9baadc35df57` applied to [AssetRipper/Cpp2IL](https://github.com/AssetRipper/Cpp2IL/tree/291ce6cb95e9cbe661831c53d5ed8fff833d8318). The work of Sam Byass (Samboy063) and other contributors remains under the MIT license in `reader/LICENSE`. See `reader/Standalone/LICENSE.txt` for the original patch notice.

Use PowerShell 7.7.0, the [Microsoft.NETCore.App.Ref 10.0.0](https://www.nuget.org/packages/Microsoft.NETCore.App.Ref/10.0.0) reference assemblies and the extracted official loader. Adjust these paths as needed. The included source already contains the change, so skip the patch application step in `reader/BUILD.md`.

```powershell
$refs = '.\Microsoft.NETCore.App.Ref.10.0.0\ref\net10.0'
$gen = '.\lustral-win-x64-il2cpp\Lustral\generator'
.\reader\build.ps1 -SourceRoot .\reader -ReferenceDir $refs -GeneratorDir $gen
```

The script checks `reader/artifacts/LibCpp2IL.dll` against the release hash. See `reader/BUILD.md` for the clean checkout procedure and compiler details.

## Build or modify the LGPL components

The player ZIP uses LustralTeam's binaries for Lustral and Il2CppInterop. The corresponding source is included under the original terms. See `Lustral-0.1.0/COPYING`, `Lustral-0.1.0/COPYING.LESSER`, `Il2CppInterop-1f168bf/LICENSE` and `bundle/README.txt`. The scripts and notices for this bundle do not restrict your rights to modify or replace these components.

**LustralTeam / Lustral** · [v0.1.0](https://github.com/LustralTeam/Lustral/tree/d8bacd68609ae2fac843517b273d2422759c8dfb)

Use Windows, the .NET 10 SDK and Visual Studio 2022 17.14 or newer with Desktop development with C++. See the upstream README and CONTRIBUTING guide for prerequisites and tests. The following commands build the managed projects, native loader and release packages.

```powershell
Set-Location .\Lustral-0.1.0
dotnet build Lustral.slnx
.\stage0\build.ps1
.\tools\pack.ps1
Set-Location ..
```

**BepInEx / Il2CppInterop** · [PR 238](https://github.com/BepInEx/Il2CppInterop/pull/238) · [source revision](https://github.com/BepInEx/Il2CppInterop/tree/1f168bf1f75de3a9ca1d6abfb182355dc79c7d26)

The `Il2CppInterop-1f168bf` directory includes `Il2CppInterop.sln` and the upstream build scripts. Run `dotnet build Il2CppInterop.sln` there with the required SDKs and targeting packs. Lustral uses the ds5678 packages and adapts the generator for Cpp2IL 1.0.9 during its own build. The exact changes by LustralTeam are in `Lustral-0.1.0/src/Lustral.Generator/Lustral.Generator.csproj`. See also the upstream third-party notices supplied in the player ZIP.

To test a modified build, extract the loader to a separate staging folder and replace the relevant files in their original locations with compatible builds. Place your reader in `Lustral/generator`. The packaging script checks the published inputs for reproducibility and is unnecessary for installing modified copies.
