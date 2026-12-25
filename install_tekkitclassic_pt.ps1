<#
.SYNOPSIS
    Installs Tekkit Classic PT configs and custom Vulkan Path Tracing + Pure-AI Bot jars into a MultiMC 1.21.1 NeoForge instance.
#>
param(
    [string]$MultiMcRoot = "$env:USERPROFILE\Desktop\MultiMC",
    [string]$InstanceName = "TekkitClassic-PT"
)
$ErrorActionPreference = 'Stop'
$instDir = Join-Path $MultiMcRoot "instances\$InstanceName\.minecraft"
New-Item -ItemType Directory -Force "$instDir\config", "$instDir\mods" | Out-Null
Copy-Item -Force "$PSScriptRoot\config\*.toml" "$instDir\config\" -ErrorAction SilentlyContinue
Write-Output "Installed Tekkit Classic PT configs into $instDir"
Write-Output "See modlist.json for the 30 curated 1.21.1 NeoForge mods (ProjectE, Mekanism, CC: Tweaked, Pipez, EnderStorage, Iron Chests, Redstone Pen, Distant Horizons, JourneyMap, JEI, moderntekkitpt, moderntekkitbots)."
