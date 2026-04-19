---
layout: center
class: text-center
title: Architektur
---

# Architektur

<div class="grid grid-cols-2 gap-12 pt-8 text-left">

<div>

## Hardware

<v-clicks class="pt-4">

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Systemspeicher (SRAM)</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    512 KB schnellen 10ns SRAM.<br>
    24-Bit-Adressierung. Kein Bank-Switching nötig (aber möglich).
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Dual-Chip Architektur</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Strikter Split: eZ80 für Code, ESP32 kapselt das VRAM.<br>
    Eine interne serielle Datenleitung verbindet beide asynchron.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Schnittstellen & I/O</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    34-Pin GPIO (RasPi-kompatibel) für Hardware-Hacks.<br>
    Ports für SD-Karten, USB, PS/2 und reines Audio-Out.
  </div>
</div>

</v-clicks>

</div>

<div>

## Software

<v-clicks class="pt-4">

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Betriebssystem (MOS)</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Das Machine Operating System bootet instantan.<br>
    Bietet rudimentäre Syscalls für nacktes Assembly.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Quark VDP & Sound-Engine</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Bare-Metal Grafik- und Audio-Stack auf dem ESP32.<br>
    Bietet klassische Synthesizer und echtes Sample-Playback (WAV).
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">BBC BASIC Interpreter</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Wird vom MOS als externe Anwendung geladen.<br>
    Glänzt mit integriertem Z80 Inline-Assembler.
  </div>
</div>

</v-clicks>

</div>

</div>
