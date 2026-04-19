---
layout: default
title: Grafik-Programmierung
---

# Grafik-Programmierung
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-4">Zeichnen mit PLOT, DRAW und MOVE</h2>

<div class="grid grid-cols-2 gap-8 pt-2 text-left">

<div>

<v-clicks>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Einfache Formen</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #ED9055;">10</span> <span style="color: #30B2A1;">MODE</span> 8 : <span style="color: #666;">REM 320x240, 64 Farben</span><br>
    <span style="color: #ED9055;">20</span> <span style="color: #30B2A1;">GCOL</span> 0, 4 : <span style="color: #666;">REM Farbe Blau</span><br>
    <span style="color: #ED9055;">30</span> <span style="color: #30B2A1;">MOVE</span> 50, 50<br>
    <span style="color: #ED9055;">40</span> <span style="color: #30B2A1;">DRAW</span> 200, 50<br>
    <span style="color: #ED9055;">50</span> <span style="color: #30B2A1;">DRAW</span> 200, 150<br>
    <span style="color: #ED9055;">60</span> <span style="color: #30B2A1;">DRAW</span> 50, 150<br>
    <span style="color: #ED9055;">70</span> <span style="color: #30B2A1;">DRAW</span> 50, 50
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Gefuellte Dreiecke</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #ED9055;">10</span> <span style="color: #30B2A1;">MODE</span> 8<br>
    <span style="color: #ED9055;">20</span> <span style="color: #30B2A1;">GCOL</span> 0, 1 : <span style="color: #666;">REM Rot</span><br>
    <span style="color: #ED9055;">30</span> <span style="color: #30B2A1;">MOVE</span> 160, 20<br>
    <span style="color: #ED9055;">40</span> <span style="color: #30B2A1;">MOVE</span> 60, 200<br>
    <span style="color: #ED9055;">50</span> <span style="color: #30B2A1;">PLOT</span> 85, 260, 200 : <span style="color: #666;">REM Gefuellt</span>
  </div>
</div>

</v-clicks>

</div>

<div>

<v-clicks>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Kreise & Pixel</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #666;">REM Kreis zeichnen</span><br>
    <span style="color: #ED9055;">10</span> <span style="color: #30B2A1;">GCOL</span> 0, 3 : <span style="color: #666;">REM Gelb</span><br>
    <span style="color: #ED9055;">20</span> <span style="color: #30B2A1;">MOVE</span> 160, 120 : <span style="color: #666;">REM Mitte</span><br>
    <span style="color: #ED9055;">30</span> <span style="color: #30B2A1;">PLOT</span> 145, 220, 120 : <span style="color: #666;">REM Kreis</span><br>
    <br>
    <span style="color: #666;">REM Einzelner Pixel</span><br>
    <span style="color: #ED9055;">40</span> <span style="color: #30B2A1;">PLOT</span> 69, 10, 10
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Farben definieren (RGB)</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #666;">REM Farbe 1 auf Cyan setzen</span><br>
    <span style="color: #30B2A1;">VDU</span> 19, 1, 255, 0, 255, 255<br>
    <br>
    <span style="color: #666;">REM Vorder/Hintergrundfarbe</span><br>
    <span style="color: #30B2A1;">GCOL</span> 0, 1 : <span style="color: #666;">REM Vordergrund</span><br>
    <span style="color: #30B2A1;">GCOL</span> 0, 128+2 : <span style="color: #666;">REM Hintergrund</span>
  </div>
</div>

</v-clicks>

</div>

</div>
