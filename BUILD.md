# Rebuild the metadata reader

The release uses PowerShell 7.7.0 on Windows x64 with its bundled Roslyn 5.9.0.0 compiler. Run the commands below in a fresh checkout of this repository. Use a separate workspace for the build inputs. No game installation is needed.

## Inputs

- [AssetRipper/Cpp2IL](https://github.com/AssetRipper/Cpp2IL/tree/291ce6cb95e9cbe661831c53d5ed8fff833d8318) at `291ce6cb95e9cbe661831c53d5ed8fff833d8318` (LibCpp2IL 1.0.9).
- [Cpp2IL PR 636 by glockyco](https://github.com/SamboyCoding/Cpp2IL/pull/636), commit `984832ed48308c678f86d022646b9baadc35df57`. A copy is included as `metadata-v112.patch`.
- [Microsoft.NETCore.App.Ref 10.0.0](https://www.nuget.org/packages/Microsoft.NETCore.App.Ref/10.0.0). Extract the NuGet package to get `ref\net10.0`.
- [Lustral v0.1.0](https://github.com/LustralTeam/Lustral/releases/tag/v0.1.0). Extract `lustral-win-x64-il2cpp.zip` to get `Lustral\generator`. The script checks the generator version and references `AssetRipper.Primitives.dll`.

## Apply the patch

Run these commands in PowerShell with Git installed. Keep the upstream source outside this repository.

```powershell
$src = Join-Path (Split-Path -Parent $PWD.Path) 'Cpp2IL-reader-build'
$patch = (Resolve-Path -LiteralPath '.\metadata-v112.patch').Path
Get-FileHash -LiteralPath $patch -Algorithm SHA256
git clone --filter=blob:none --no-checkout https://github.com/AssetRipper/Cpp2IL.git $src
git -C $src sparse-checkout set --cone LibCpp2IL
git -C $src -c core.autocrlf=false checkout --detach 291ce6cb95e9cbe661831c53d5ed8fff833d8318
git -C $src -c core.autocrlf=false apply --check $patch
git -C $src -c core.autocrlf=false apply $patch
```

The SHA-256 of the included patch is `46DB857C60024CA777F626928D63897FA739F024D3A26393D33345755C03AFF5`. The patch touches ten metadata source files. Use a clean source tree without any generated C# files.

## Compile and verify

Adjust the two example input directories below to match where you extracted the dependencies.

```powershell
$refs = '..\Microsoft.NETCore.App.Ref.10.0.0\ref\net10.0'
$gen = '..\lustral-win-x64-il2cpp\Lustral\generator'
.\build.ps1 -SourceRoot $src -ReferenceDir $refs -GeneratorDir $gen
```

The script writes `artifacts\LibCpp2IL.dll` inside this checkout. It leaves the input directories untouched. It checks the output against the SHA-256 of the released DLL.

```text
FA4B871E8E413005B8D7297060000C24DE6B5BC1BFEF09902758D9B0857F0079
```

The reference build emits CS1701 warnings because the bundled AssetRipper.Primitives assembly references System.Runtime 9 while this build targets .NET 10. The compiler version and reference set can affect the output hash. The assembly retains version 1.0.9.0 for compatibility and carries an unofficial build label.
