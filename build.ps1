# Build the reader from a patched LibCpp2IL source tree. No game installation is needed.
# See BUILD.md for the exact inputs used in the release.
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$SourceRoot,
    [Parameter(Mandatory)][string]$ReferenceDir,
    [Parameter(Mandatory)][string]$GeneratorDir
)
$ErrorActionPreference = 'Stop'
$source = (Resolve-Path -LiteralPath (Join-Path $SourceRoot 'LibCpp2IL')).Path
$gen = (Resolve-Path -LiteralPath $GeneratorDir).Path
$refs = (Resolve-Path -LiteralPath $ReferenceDir).Path
if (!(Test-Path -LiteralPath "$refs\System.Runtime.dll")) { throw 'Missing .NET 10 reference assemblies.' }
if ((Get-FileHash -LiteralPath "$gen\AssetRipper.Primitives.dll").Hash -ne '9E431F3CB8A17A258EE0DBCCEF11A766052435C5BBFCE377BF6E0585676833AB') {
    throw 'Use the generator folder from the official Lustral v0.1.0 IL2CPP archive.'
}
if (@(Get-ChildItem -LiteralPath $source -File -Recurse -Filter '*.cs').Count -ne 178) {
    throw 'Expected 178 C# source files. Check the revision and use a clean patched source tree.'
}
if (!(Test-Path -LiteralPath "$source\Metadata\Il2CppGeneratedMethodTypeInfo.cs")) { throw 'Apply PR 636 first' }
if ((Get-FileHash -LiteralPath "$gen\Lustral.Generator.dll").Hash -ne '157955863E97E88753CC1C455BE2D174FE74C4E1C4EC95B17130C3484ABFE245') { throw 'Unexpected generator' }
Add-Type -Path "$PSHOME\Microsoft.CodeAnalysis.dll"
Add-Type -Path "$PSHOME\Microsoft.CodeAnalysis.CSharp.dll"
$references=[Collections.Generic.List[Microsoft.CodeAnalysis.MetadataReference]]::new()
$paths = @(Get-ChildItem -LiteralPath $refs -Filter '*.dll' -File) + @(Get-Item -LiteralPath "$gen\AssetRipper.Primitives.dll")
foreach ($file in $paths) { $references.Add([Microsoft.CodeAnalysis.MetadataReference]::CreateFromFile($file.FullName)) }
$parse=[Microsoft.CodeAnalysis.CSharp.CSharpParseOptions]::Default.WithLanguageVersion([Microsoft.CodeAnalysis.CSharp.LanguageVersion]::CSharp12).WithPreprocessorSymbols([string[]]@('NET','NET10_0','NETCOREAPP','NETCOREAPP3_1_OR_GREATER','NET5_0_OR_GREATER','NET6_0_OR_GREATER','NET7_0_OR_GREATER','NET8_0_OR_GREATER','NET9_0_OR_GREATER','NET10_0_OR_GREATER','TRACE'))
$trees=[Collections.Generic.List[Microsoft.CodeAnalysis.SyntaxTree]]::new()
foreach ($file in (Get-ChildItem -LiteralPath $source -File -Filter '*.cs' -Recurse | Sort-Object -Property FullName)) {
    $path = [IO.Path]::GetRelativePath($source,$file.FullName).Replace('\','/')
    $trees.Add([Microsoft.CodeAnalysis.CSharp.CSharpSyntaxTree]::ParseText([IO.File]::ReadAllText($file.FullName),$parse,$path))
}
$attributes=@'
using System.Reflection;
[assembly: AssemblyTitle("LibCpp2IL")]
[assembly: AssemblyDescription("Unofficial metadata v112 compatibility build for OPERATOR. AssetRipper LibCpp2IL 1.0.9 with Cpp2IL PR 636.")]
[assembly: AssemblyCopyright("Copyright © Samboy063 2019-2026")]
[assembly: AssemblyVersion("1.0.9.0")]
[assembly: AssemblyFileVersion("1.0.9.0")]
[assembly: AssemblyInformationalVersion("1.0.9+291ce6c.pr636.984832e.unofficial")]
[assembly: System.Runtime.Versioning.TargetFramework(".NETCoreApp,Version=v10.0")]
'@
$trees.Add([Microsoft.CodeAnalysis.CSharp.CSharpSyntaxTree]::ParseText($attributes,$parse,'BuildInfo.cs'))
$options=[Microsoft.CodeAnalysis.CSharp.CSharpCompilationOptions]::new([Microsoft.CodeAnalysis.OutputKind]::DynamicallyLinkedLibrary).WithOptimizationLevel([Microsoft.CodeAnalysis.OptimizationLevel]::Release).WithNullableContextOptions([Microsoft.CodeAnalysis.NullableContextOptions]::Enable).WithDeterministic($true)
$compilation=[Microsoft.CodeAnalysis.CSharp.CSharpCompilation]::Create('LibCpp2IL',$trees,$references,$options)
$buffer=[IO.MemoryStream]::new()
$resources=$compilation.CreateDefaultWin32Resources($true,$false,$null,$null)
try {
    $result=$compilation.Emit($buffer,$null,$null,$resources)
    $result.Diagnostics | Where-Object Severity -in 'Warning','Error' | ForEach-Object {$_.ToString()} | Select-Object -First 25
    if (!$result.Success) { throw 'Failed to build library' }
    $dest = Join-Path $PSScriptRoot 'artifacts'
    [IO.Directory]::CreateDirectory($dest) | Out-Null
    $output = Join-Path $dest 'LibCpp2IL.dll'
    [IO.File]::WriteAllBytes($output,$buffer.ToArray())
    [Reflection.AssemblyName]::GetAssemblyName($output).FullName
    $hash = (Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash
    "Built $output"
    "SHA-256 $hash"
    if ($hash -ne 'FA4B871E8E413005B8D7297060000C24DE6B5BC1BFEF09902758D9B0857F0079') {
        throw 'Output differs from the released DLL. Check the compiler version and inputs.'
    }
} finally { $resources.Dispose(); $buffer.Dispose() }
