---
layout: default
title: Das VDU Befehlssystem
---

# VDU &ndash; Die Grafik-Schnittstelle
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-4">Kommunikation zwischen eZ80 und ESP32</h2>

<div class="grid grid-cols-2 gap-10 pt-2 text-left">

<div>

<v-clicks>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Das VDU-Prinzip</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    VDU-Befehle senden Byte-Sequenzen an den ESP32-VDP.<br>
    Basiert auf dem klassischen BBC Micro Standard (1981).
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Wichtige VDU-Codes</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #30B2A1;">VDU</span> 12 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">: REM Bildschirm loeschen</span><br>
    <span style="color: #30B2A1;">VDU</span> 22,n &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">: REM Grafikmodus setzen</span><br>
    <span style="color: #30B2A1;">VDU</span> 19,l,p,r,g,b <span style="color: #666;">: REM Farbe definieren</span><br>
    <span style="color: #30B2A1;">VDU</span> 25,m,x;y; &nbsp;&nbsp;<span style="color: #666;">: REM PLOT-Befehl</span><br>
    <span style="color: #30B2A1;">VDU</span> 23,27,... &nbsp;&nbsp;<span style="color: #666;">: REM Agon-Erweiterungen</span>
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Semikolon-Syntax</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Werte mit Semikolon = 16-Bit Little-Endian.<br>
    <code class="text-[#ED9055]">VDU 25,69,100;200;</code> sendet 7 Bytes an den VDP.
  </div>
</div>

</v-clicks>

</div>

<div>

<v-clicks>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Grafikmodi (VDU 22)</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    Modus 0: &nbsp;640x480 &nbsp;16 Farben<br>
    Modus 1: &nbsp;640x480 &nbsp; 4 Farben<br>
    Modus 8: &nbsp;320x240 &nbsp;64 Farben<br>
    Modus 3: &nbsp;640x480 &nbsp;Nur Text<br>
    Modus 18: 1024x768 &nbsp; 2 Farben
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">BASIC-Wrapper</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Viele VDU-Befehle haben bequeme BASIC-Aequivalente:<br>
    <code class="text-[#30B2A1]">MODE 8</code> statt VDU 22,8<br>
    <code class="text-[#30B2A1]">GCOL 0,4</code> statt VDU 18,0,4<br>
    <code class="text-[#30B2A1]">CLG</code> statt VDU 16
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Agon-Erweiterungen</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    VDU 23,27 = Agon-spezifische Erweiterungen.<br>
    Sprites, Bitmaps, Double-Buffering, Maus-Support.
  </div>
</div>

</v-clicks>

</div>

</div>
