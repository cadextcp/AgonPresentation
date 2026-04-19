---
layout: default
title: Der Generationswechsel
---

# Der Generationswechsel
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-6">Vom historischen Z80 zum modernen eZ80</h2>

<v-clicks class="text-sm space-y-4 pr-4">

- <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 2;">End of Life Z80 (April 2024)</span><br>
  Zilog stoppt nach fast 50 Jahren die Produktion des originalen Z80-Chips. Die historische Basis für Kult-Systeme wie ZX Spectrum, Amstrad CPC und MSX bricht als physisches Bauteil weg.

- <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 2;">Die hardwarenahe Evolution</span><br>
  Das AgonLight nutzt logischerweise keinen Software-Emulator, sondern den eZ80 – Zilogs direkten architektonischen Nachfolger für den Embedded-Bereich.

- <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 2;">100% Binärkompatibilität</span><br>
  Er führt klassisches Assembly exakt aus, nutzt intern jedoch eine hoch-effiziente Pipelined-Architektur für deutlich höhere IPC bei bis zu 50 MHz Taktfrequenz.

- <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 2;">Die schnellste reine 8-Bit-CPU</span><br>
  Der klassische Z80 scheiterte beim Hochtakten physikalisch an seinem internen Phasengenerator. In einem Taktzyklus gab es 2 Phasen (Vorbereiten/Ausführen), deren Toleranzen sich bei schnellen Taktzyklen überschnitten und Abstürze provozierten. Der moderne eZ80 löst diesen Flaschenhals durch sauberes Pipelining und erreicht stabile 50 MHz.

</v-clicks>
