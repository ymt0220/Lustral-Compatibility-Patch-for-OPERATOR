Lustral v0.1.0 + OPERATOR compatibility patch v0.0.1
Windows x64, IL2CPP | Unofficial community bundle | 20 December 2026

CREDITS
All credit for the Lustral mod loader goes to LustralTeam and its
contributors. Please support the original project.
https://github.com/LustralTeam/Lustral

This package includes the Lustral loader and the metadata v112 fix.
It contains no game files or gameplay mods. It is intended for OPERATOR
Steam build 27537418 (December 19 update). Other builds are unverified.

INSTALL

For a fresh installation, close OPERATOR. In the Steam Library, open
OPERATOR and choose the gear icon > Manage > Browse local files.
Extract the ZIP and copy Lustral, Mods and winhttp.dll into the folder
containing OPERATOR.exe. Keep both folders beside OPERATOR.exe.

Mods is empty so you can install mods before the first launch. If you
already have a Mods folder, keep its contents. For PvE Trainer, download
it separately and copy its pve.trainer folder into OPERATOR\Mods.
Check that OPERATOR\Mods\pve.trainer\mod.toml exists.
Start the game through Steam with mods enabled. Let Lustral finish setup.
Check Lustral\Logs\latest.log if setup fails. The reader is already patched.

If a loader or winhttp.dll is already present, check which one you have
before changing anything. Skip this bundle if mods load correctly or you
use a newer loader. If stock Lustral v0.1.0 reports "We support 23-108,
got 112", use the standalone patch to replace only the reader.
https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/tag/v0.0.1

To remove this fresh installation, close the game. If no other mods need
Lustral, move this bundle's Lustral folder and winhttp.dll outside the
game directory. Keep your Mods folder and any existing configuration.
When upgrading Lustral, use the reader provided with the new version.

OPEN SOURCE AND REUSE

The packaging script and original bundle documentation are released
under the GNU Lesser General Public License, version 3 (LGPL-3.0-only).
You may use, study, modify and redistribute them under those terms.
Keep the licenses and attribution notices, identify changes with dates
and provide corresponding source for the LGPL components you distribute
in binary form. See Lustral\COPYING.LESSER and Lustral\COPYING.
Each third-party component retains its own license and credits.

COMPONENTS AND CHANGES

Packaged on 20 December 2026. This is an independent
redistribution. No affiliation with or endorsement by LustralTeam, the
Cpp2IL maintainers or Vector Interactive is implied. The software comes
without warranty.

LustralTeam created Lustral. This bundle preserves every file in the
Lustral v0.1.0 Windows x64 IL2CPP distribution except for one replacement:
Lustral\generator\LibCpp2IL.dll. The additions are these notices and
an empty Mods folder at the top level of the ZIP.
The loader and Il2CppInterop assemblies were left unchanged.
https://github.com/LustralTeam/Lustral/releases/tag/v0.1.0
Lustral source commit d8bacd68609ae2fac843517b273d2422759c8dfb

Lustral and BepInEx/Il2CppInterop are distributed under GNU LGPL v3.
See Lustral\COPYING.LESSER and Lustral\COPYING for the complete terms.
LustralTeam's changes to Il2CppInterop.Generator.dll dated 10 October
2026 are documented in Lustral\THIRD-PARTY-NOTICES.md. The build rules
are in src/Lustral.Generator/Lustral.Generator.csproj in Lustral's source.
https://github.com/BepInEx/Il2CppInterop/pull/238
Il2CppInterop source commit 1f168bf1f75de3a9ca1d6abfb182355dc79c7d26

You may replace the LGPL libraries with compatible modified builds.
This package imposes no additional restrictions on modifying the libraries
or reverse engineering to debug those modifications. Other components
retain their respective licenses. See Lustral\THIRD-PARTY-NOTICES.md
and the LICENSE and THIRD-PARTY-NOTICES files under Lustral\dotnet
and Lustral\generator\crossgen2.

The replacement is the same reader as standalone patch v0.0.1, built
on 19 December 2026 from AssetRipper.LibCpp2IL 1.0.9 with glockyco's
metadata v112 change from Cpp2IL PR 636. Credits to Sam Byass (Samboy063),
AssetRipper, glockyco and the Cpp2IL contributors.
https://github.com/AssetRipper/Cpp2IL/tree/291ce6cb95e9cbe661831c53d5ed8fff833d8318
https://github.com/SamboyCoding/Cpp2IL/pull/636
Change commit 984832ed48308c678f86d022646b9baadc35df57

Standalone\LICENSE.txt preserves the original standalone patch notice
and full MIT license. The packaging statement in that notice describes
the standalone patch only. This combined ZIP also includes Lustral.

CORRESPONDING SOURCE AND BUILD INSTRUCTIONS

The following source archive is available free of charge alongside the
player ZIP. It includes the Lustral and Il2CppInterop source trees, the
patched reader source, patch, build scripts and assembly instructions.
https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/download/bundle-v0.0.1/Source-Lustral-v0.1.0-OPERATOR-Patch-v0.0.1.zip
Release and SHA-256 checksums
https://github.com/ymt0220/Lustral-Compatibility-Patch-for-OPERATOR/releases/tag/bundle-v0.0.1
