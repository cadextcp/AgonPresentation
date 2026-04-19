---
layout: image-left
image: /Agon-light-System-Diagram.webp
backgroundSize: contain
title: Grafik-Pipeline Features
---

# Die Quark Grafik-Pipeline
<v-clicks class="pr-2 -mt-2">

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Das Smart-Terminal Prinzip</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Nutzt Befehle im klassischen BBC Micro VDU-Standard.<br>
    Der Z80 schickt Text-Codes, der ESP32 erstellt erzeugte Grafik.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Hardware Plotting-Engine</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Primitive Operationen (Linien, Dreiecke, Polygone).<br>
    Nativ im ESP32 berechnet, Z80-Kern bleibt völlig frei.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Sprite- & Tile-Engine</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Bis zu 256 Hardware-Sprites parallel im VRAM.<br>
    Ideal für sauberes Scrollen und 2D-Spieleengines.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Vsync & Double-Buffering</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Vsync: Stabile 60 Bilder pro Sekunde am VGA-Port.<br>
    Double-Buffering: Bilder bauen sich unsichtbar ruckelfrei auf.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Open-Source Hackability</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Die VDP-Firmware lässt sich komplett frei in C++ erweitern.<br>
    Eigene hochoptimierte Grafik-Algorithmen sind direkt einflashbar!
  </div>
</div>

</v-clicks>
