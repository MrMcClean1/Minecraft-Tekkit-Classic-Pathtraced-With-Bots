<#
.SYNOPSIS
    Stages a 100% multiplayer-compatible Tekkit Classic PT Dedicated Server (1.21.1 NeoForge)
    by copying only the 27 server-safe mods (excluding client-only Sodium, ImmediatelyFast, and moderntekkitpt)
    plus shared bot/DH configs.
#>
param(
    [string]$ClientModsDir = "$env:USERPROFILE\Desktop\MultiMC\instances\TekkitClassic-PT\.minecraft\mods",
    [string]$ServerDir = "C:\MinecraftServer\TekkitClassic-PT"
)
$ErrorActionPreference = 'Stop'
$manifest = Get-Content "$PSScriptRoot\server_modlist.json" -Raw | ConvertFrom-Json
New-Item -ItemType Directory -Force "$ServerDir\mods", "$ServerDir\config" | Out-Null
$copied = 0
foreach ($m in $manifest.mods) {
    $src = Join-Path $ClientModsDir $m.filename
    if (Test-Path $src) {
        Copy-Item -Force $src (Join-Path "$ServerDir\mods" $m.filename)
        $copied++
    } else {
        Write-Warning "Missing mod jar in client folder: $($m.filename)"
    }
}
Copy-Item -Force "$PSScriptRoot\config\moderntekkitbots-common.toml" "$ServerDir\config\" -ErrorAction SilentlyContinue
Copy-Item -Force "$PSScriptRoot\config\DistantHorizons.toml" "$ServerDir\config\" -ErrorAction SilentlyContinue
Write-Output "Staged $copied/$($manifest.mod_count) server-safe Tekkit Classic PT mods into $ServerDir"
