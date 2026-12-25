# Minecraft Tekkit Classic PT (1.21.1 NeoForge + Vulkan Hardware Path Tracing + Pure-AI Bots)

A lightweight, lightning-fast remake of the classic **Tekkit Classic (1.2.5)** experience built on **Minecraft 1.21.1 NeoForge** with our full **Vulkan Hardware Ray Tracing (ReSTIR DI/GI + NVIDIA SER + DLSS-RR/SVGF)** engine and **Selective Hybrid Pure-AI Companion Bots**.

## Highlights
- **Faithful Tekkit Classic Core (~30 mods, boots in ~15 seconds):**
  - **Equivalent Exchange 2** -> **ProjectE** (`PE1.1.0` with Transmutation Table, Energy Condensers, EMC)
  - **IndustrialCraft 2 + Nuclear Reactors** -> **Mekanism + Mekanism Generators + Mekanism Tools**
  - **ComputerCraft** -> **CC: Tweaked** (Lua Turtles & Computers)
  - **BuildCraft Pipes** -> **Pipez** (Item, Fluid, Energy, Universal Pipes)
  - **RedPower Logic & Wiring** -> **Redstone Pen + Little Big Redstone**
  - **EnderStorage & Iron Chests** -> **EnderStorage + Iron Chests + Sophisticated Storage/Backpacks**
  - **Exploration & QoL** -> **Distant Horizons**, **JourneyMap**, **JEI**, **Jade**, **Waystones**, **Sodium**, **ModernFix**, **FerriteCore**, **ImmediatelyFast**
- **Full Vulkan Hardware Path Tracing (`moderntekkitpt`):**
  - 16-candidate stratified RIS + Spatiotemporal ReSTIR GI + 5-pass A-Trous SVGF + NVIDIA SER + Streamline DLSS-RR auto-SVGF fallback
  - Full Distant Horizons depth-aware LOD blending with physical volumetric clouds
  - **Shoulder + Behind-the-Back F5 Camera** (`F8` keybind / Path Tracer Options)
  - Optional Alpha & Beta nostalgia resource packs included
- **Selective Hybrid Pure-AI Companion Bots (`moderntekkitbots`):**
  - Local Ollama `minecraft-qwen:0.8b` (Pure-AI motor) + `atm10-qwen:4b` (planner/chat)
  - Variable threat-aware combat ranges (melee, archers, ghasts, modded bosses, incoming fireball dodge/reflect)
  - Universal `/spectate world` and `/spectate <bot>` camera modes

## Quick Install (MultiMC / Prism Launcher)
```powershell
powershell -ExecutionPolicy Bypass -File .\install_tekkitclassic_pt.ps1 -MultiMcRoot "C:\Path\To\MultiMC"
```
