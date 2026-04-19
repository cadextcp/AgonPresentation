---
layout: default
title: MOS Kommandozeile
---

# Die MOS Kommandozeile
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-6">Das Machine Operating System</h2>

<v-clicks class="text-sm space-y-3 pr-4 -mt-2">

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Instant Boot</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Nach dem Einschalten erscheint sofort der MOS-Prompt.<br>
    Keine Wartezeit &ndash; das System ist in Millisekunden bereit.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Wichtige MOS-Befehle</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed font-mono bg-[#111] p-3 border border-[#333] mt-2">
    <span style="color: #30B2A1;">*</span> . &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">-- Verzeichnis anzeigen (DIR)</span><br>
    <span style="color: #30B2A1;">*</span> cat file.txt &nbsp;<span style="color: #666;">-- Dateiinhalt anzeigen</span><br>
    <span style="color: #30B2A1;">*</span> cd ordner &nbsp;&nbsp;&nbsp;<span style="color: #666;">-- Verzeichnis wechseln</span><br>
    <span style="color: #30B2A1;">*</span> run prog.bin &nbsp;<span style="color: #666;">-- Programm ausfuehren</span><br>
    <span style="color: #30B2A1;">*</span> load basic.bin<span style="color: #666;"> -- BBC BASIC starten</span>
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">SD-Karten Dateisystem</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    MOS arbeitet direkt mit FAT32 auf der MicroSD.<br>
    Dateien einfach am PC bearbeiten und auf die Karte kopieren.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Autoexec</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Die Datei <code class="text-[#ED9055]">autoexec.txt</code> im Root wird beim Boot ausgefuehrt.<br>
    Ideal um direkt ins BASIC oder ein eigenes Programm zu starten.
  </div>
</div>

</v-clicks>
