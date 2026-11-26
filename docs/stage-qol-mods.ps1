# Requires PowerShell 7. Use a new staging directory outside the game installation.
# Keep these Windows download pins in sync with game.yml.
param(
    [Parameter(Mandatory)]
    [string]$Destination
)

$ErrorActionPreference = 'Stop'
$ProgressPreference = 'SilentlyContinue'
$destinationPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Destination)
$parentPath = [IO.Path]::GetDirectoryName($destinationPath)
if (-not [IO.Directory]::Exists($parentPath) -or (Test-Path -LiteralPath $destinationPath)) {
    throw 'Destination must be a new directory under an existing parent.'
}

$urls = 'https://api.ficsit.app/v1/version'
$mods = @(
    @{ Id = 'sml'; Plugin = 'SML'; Version = '3.12.1'; Url = "$urls/CzPqe1eeMDoBUw/Windows/download"; Hash = '33a11d6a70f1476ed572ad06963715ac829d166546c1ceca8080b2a7a8f113aa' }
    @{ Id = 'infinite-nudge'; Plugin = 'InfiniteNudge'; Version = '3.1.0'; Url = "$urls/4kT3yYGvDN2gAn/Windows/download"; Hash = '3c73160444404c7da12bc33e4522eb7dc8c3381338763b2fb0b0fddddb57153f' }
    @{ Id = 'infinite-zoop'; Plugin = 'InfiniteZoop'; Version = '1.11.3'; Url = "$urls/8WrhLqgijSmiyc/Windows/download"; Hash = 'deccc31ba268be31fb2880344685250ab240bbbc3dd548f3c9b5aa413e7b25bd' }
    @{ Id = 'construction-preferences'; Plugin = 'ConstructionPreferences'; Version = '2.1.1'; Url = "$urls/69D6rpTPvai1nk/Windows/download"; Hash = 'eef56731f36b3e4f5948d5356109d63201b1599cb7e752457194b1060ce77fd9' }
)

$scratch = Join-Path $parentPath ".gco-satisfactory-$([guid]::NewGuid())"
[IO.Directory]::CreateDirectory($scratch) | Out-Null
$staged = Join-Path $scratch 'staged'
try {
    foreach ($mod in $mods) {
        $archive = Join-Path $scratch "$($mod.Id).zip"
        Invoke-WebRequest -Uri $mod.Url -OutFile $archive
        if ((Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash -ne $mod.Hash) {
            throw "SHA-256 mismatch for $($mod.Id)."
        }

        $extracted = Join-Path $scratch $mod.Id
        [IO.Compression.ZipFile]::ExtractToDirectory($archive, $extracted)
        $descriptor = Get-Content -LiteralPath (Join-Path $extracted "$($mod.Plugin).uplugin") -Raw | ConvertFrom-Json
        if ($descriptor.VersionName -ne $mod.Version) {
            throw "Unexpected plug-in version for $($mod.Id)."
        }

        $modRoot = Join-Path $staged "$($mod.Id)/FactoryGame/Mods"
        if ($descriptor.GameFeature -eq $true) {
            $modRoot = Join-Path $modRoot 'GameFeatures'
        }
        [IO.Directory]::CreateDirectory($modRoot) | Out-Null
        [IO.Directory]::Move($extracted, (Join-Path $modRoot $mod.Plugin))
        Write-Host "Verified $($mod.Plugin) $($mod.Version)"
    }

    [IO.Directory]::Move($staged, $destinationPath)
} finally {
    $resolvedScratch = (Resolve-Path -LiteralPath $scratch).ProviderPath
    if ($resolvedScratch -eq $scratch) {
        Remove-Item -LiteralPath $resolvedScratch -Recurse -Force
    }
}

Write-Output $destinationPath
