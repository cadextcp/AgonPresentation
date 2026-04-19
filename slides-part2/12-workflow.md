---
layout: default
title: Entwicklungs-Workflow
---

# Entwicklungs-Workflow
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-4">Tipps fuer die taegliche Arbeit</h2>

<div class="grid grid-cols-2 gap-10 pt-2 text-left">

<div>

<v-clicks>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Der SD-Karten Workflow</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    <strong style="color: #30B2A1;">1.</strong> Code am PC im Texteditor schreiben<br>
    <strong style="color: #30B2A1;">2.</strong> Datei auf SD-Karte speichern<br>
    <strong style="color: #30B2A1;">3.</strong> SD-Karte in den Agon stecken<br>
    <strong style="color: #30B2A1;">4.</strong> Programm ausfuehren und testen<br>
    <strong style="color: #30B2A1;">5.</strong> Bei Fehler: Zurueck zu Schritt 1
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Hotswap-fuer SD-Karte</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Die meisten Boards erlauben SD-Karten-Tausch im Betrieb.<br>
    Einfach Karte raus, am PC aendern, wieder rein &ndash; fertig.<br>
    Kein Neustart noetig!
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Agon WiFi Programmer</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Dateien kabellos ueber WLAN auf die SD-Karte uebertragen.<br>
    Nutzt den eingebauten ESP32 als Webserver.
  </div>
</div>

</v-clicks>

</div>

<div>

<v-clicks>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Debugging-Strategien</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    <code class="text-[#ED9055]">PRINT</code> &ndash; Die klassische Debug-Methode.<br>
    Serielles Terminal fuer Low-Level Debugging.<br>
    <code class="text-[#ED9055]">*TRACE ON</code> im MOS fuer Befehlsverfolgung.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Emulator: Fab Agon Emulator</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Vollstaendiger Agon-Emulator fuer PC (Windows/Mac/Linux).<br>
    Schnelles Testen ohne echte Hardware moeglich.<br>
    Unterstuetzt VDP, Sound, Keyboard und SD-Karte.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Verzeichnisstruktur</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    /mos/ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">-- MOS Firmware</span><br>
    /bbcbasic.bin <span style="color: #666;">-- BASIC Interpreter</span><br>
    /autoexec.txt <span style="color: #666;">-- Boot-Skript</span><br>
    /programs/ &nbsp;&nbsp;&nbsp;<span style="color: #666;">-- Eigene Programme</span><br>
    /games/ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">-- Spiele & Demos</span>
  </div>
</div>

</v-clicks>

</div>

</div>
