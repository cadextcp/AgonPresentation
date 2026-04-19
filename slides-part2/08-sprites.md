---
layout: default
title: Sprite-Programmierung
---

# Sprite-Programmierung
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-4">Hardware-Sprites des Agon VDP</h2>

<div class="grid grid-cols-2 gap-8 pt-2 text-left">

<div>

<v-clicks>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Sprites im Ueberblick</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Bis zu 256 Hardware-Sprites gleichzeitig.<br>
    Werden komplett im ESP32-VRAM verwaltet.<br>
    Der eZ80 sendet nur Positionsbefehle &ndash; kein CPU-Aufwand.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Workflow</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    <strong style="color: #30B2A1;">1.</strong> Bitmap ins VRAM laden (aus Datei oder Daten)<br>
    <strong style="color: #30B2A1;">2.</strong> Sprite erstellen und Bitmap zuweisen<br>
    <strong style="color: #30B2A1;">3.</strong> Sprite aktivieren und positionieren<br>
    <strong style="color: #30B2A1;">4.</strong> Im Game-Loop nur noch Positionen aktualisieren
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Bitmap-Formate</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    RGBA8888 (32-Bit), RGBA2222, RGB332 und mehr.<br>
    Transparenz ueber Alpha-Kanal nativ unterstuetzt.
  </div>
</div>

</v-clicks>

</div>

<div>

<v-clicks>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Beispiel: Sprite laden & zeigen</span>
  <div class="text-[0.60rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #666;">REM Bitmap von SD-Karte laden</span><br>
    <span style="color: #30B2A1;">VDU</span> 23, 27, 0, 0 &nbsp;: <span style="color: #666;">REM Select Bitmap 0</span><br>
    <span style="color: #30B2A1;">VDU</span> 23, 27, 1, 16; 16; 1<br>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">: REM Create 16x16 RGBA2222</span><br>
    f% = <span style="color: #30B2A1;">OPENIN</span> "ship.rgba"<br>
    <span style="color: #30B2A1;">FOR</span> i% = 1 <span style="color: #30B2A1;">TO</span> 256<br>
    &nbsp;&nbsp;<span style="color: #30B2A1;">VDU BGET#</span>f% &nbsp;&nbsp;&nbsp;: <span style="color: #666;">REM Pixel senden</span><br>
    <span style="color: #30B2A1;">NEXT</span> : <span style="color: #30B2A1;">CLOSE#</span>f%<br>
    <br>
    <span style="color: #666;">REM Sprite 0 erstellen</span><br>
    <span style="color: #30B2A1;">VDU</span> 23, 27, 4, 0 &nbsp;: <span style="color: #666;">REM Select Sprite 0</span><br>
    <span style="color: #30B2A1;">VDU</span> 23, 27, 5 &nbsp;&nbsp;&nbsp;&nbsp;: <span style="color: #666;">REM Clear frames</span><br>
    <span style="color: #30B2A1;">VDU</span> 23, 27, 6, 0 &nbsp;: <span style="color: #666;">REM Add Bitmap 0</span><br>
    <span style="color: #30B2A1;">VDU</span> 23, 27, 11 &nbsp;&nbsp;&nbsp;: <span style="color: #666;">REM Show Sprite</span><br>
    <br>
    <span style="color: #666;">REM Position setzen</span><br>
    <span style="color: #30B2A1;">VDU</span> 23, 27, 13, 100; 80;<br>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">: REM Move to 100,80</span><br>
    <span style="color: #30B2A1;">VDU</span> 23, 27, 15 &nbsp;&nbsp;&nbsp;: <span style="color: #666;">REM Update/Refresh</span>
  </div>
</div>

</v-clicks>

</div>

</div>
