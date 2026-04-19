---
layout: default
title: Sound-Programmierung
---

# Sound-Programmierung
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-2">Audio auf dem AgonLight</h2>

<div class="grid grid-cols-2 gap-6 pt-1 text-left">

<div>

<v-clicks>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Sound-System</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Der ESP32 erzeugt Audio ueber einen internen DAC.<br>
    Mehrere gleichzeitige Sound-Kanaele verfuegbar.<br>
    Synthesizer-Wellenformen und Sample-Playback.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">SOUND Befehl</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-2 border border-[#333] leading-relaxed">
    <span style="color: #666;">REM SOUND Kanal, Lautst, Tonhoehe, Dauer</span><br>
    <span style="color: #30B2A1;">SOUND</span> 0, -15, 100, 20<br>
    <span style="color: #30B2A1;">SOUND</span> 1, -15, 150, 20<br>
    <span style="color: #30B2A1;">SOUND</span> 2, -15, 200, 20
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Wellenformen</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Rechteck, Saegezahn, Dreieck, Sinus und Rauschen.<br>
    Waehlbar ueber VDU-Befehle pro Kanal.
  </div>
</div>

</v-clicks>

</div>

<div>

<v-clicks>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Beispiel: Einfache Melodie</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-2 border border-[#333] leading-relaxed">
    <span style="color: #ED9055;">10</span> <span style="color: #666;">REM Kleine Melodie</span><br>
    <span style="color: #ED9055;">20</span> <span style="color: #30B2A1;">FOR</span> i% = 0 <span style="color: #30B2A1;">TO</span> 7<br>
    <span style="color: #ED9055;">30</span> &nbsp;&nbsp;<span style="color: #30B2A1;">READ</span> note%<br>
    <span style="color: #ED9055;">40</span> &nbsp;&nbsp;<span style="color: #30B2A1;">SOUND</span> 0, -15, note%, 10<br>
    <span style="color: #ED9055;">50</span> <span style="color: #30B2A1;">NEXT</span><br>
    <span style="color: #ED9055;">60</span> <span style="color: #30B2A1;">DATA</span> 53,69,81,89,97,89,81,69
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Wellenform wechseln</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-2 border border-[#333] leading-relaxed">
    <span style="color: #666;">REM Kanal 0 auf Saegezahn</span><br>
    <span style="color: #30B2A1;">VDU</span> 23, 0, &C0, 0, 1 <span style="color: #666;">: REM Saegezahn</span><br>
    <span style="color: #666;">REM 0=Rechteck 1=Dreieck 2=Saegezahn</span><br>
    <span style="color: #666;">REM 3=Sinus 4=Rauschen</span>
  </div>
</div>

<div class="mb-2">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Sample-Playback</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    WAV-Dateien koennen von der SD-Karte geladen<br>
    und ueber den Sound-Kanal abgespielt werden.
  </div>
</div>

</v-clicks>

</div>

</div>
