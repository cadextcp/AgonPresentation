---
theme: default
controls: false
title: AgonLight
---

# AgonLight

## Ein moderner 8-Bit Computer

<div class="text-2xl font-light pt-8" style="color: #30B2A1; font-family: 'Press Start 2P', cursive;">
  Alexander Voelskow
</div>

<div class="text-xl opacity-75 pt-4" style="color: #E74E52; font-family: 'Press Start 2P', cursive;">
  Retro Computer Dresden e.V. 2026
</div>

<div style="position: absolute; top: 20px; right: 20px;">
  <img src="/rcd-logo.png" style="max-height: 80px;" alt="Retro Computer Dresden Logo">
</div>

<script setup>
// GOTO Dialog (g-Taste) deaktivieren
if (typeof window !== 'undefined') {
  window.addEventListener('keydown', (e) => {
    if (e.key === 'g' && !e.ctrlKey && !e.metaKey && !e.altKey) {
      e.stopImmediatePropagation();
    }
  }, true);
}
</script>

<style>
#slidev-goto-dialog {
  display: none !important;
}
</style>

---
layout: center
class: text-center
title: Was ist AgonLight?
---

# Was ist AgonLight?

<div class="pt-8">
  <img src="/AgonLight2-1.jpg" class="h-80 object-contain mx-auto" alt="AgonLight">
</div>

<div class="pt-8 text-sm opacity-75 retro-text">
  "Agon light™ is the fastest and cheapest true 8-bit microcomputer ever made."
</div>
---
layout: default
title: Anwendungen und Zielgruppe
---

# Anwendungen und Zielgruppe

<div class="grid grid-cols-3 gap-6 mt-8">
  <div v-click class="bg-[#111] p-4 rounded-none border-2 border-[#ED9055] shadow-[4px_4px_0_#E74E52] hover:-translate-y-[2px] hover:-translate-x-[2px] hover:shadow-[6px_6px_0_#E74E52] transition-all duration-150">
    <div class="flex items-center gap-3 mb-3 text-[#ED9055]">
      <div class="i-carbon-game-console text-3xl"></div>
      <h3 class="m-0 font-bold uppercase" style="font-family: 'Press Start 2P', monospace; font-size: 0.6rem; line-height: 1.4; color: #ED9055;">Retro-Computing</h3>
    </div>
    <p class="text-sm opacity-90 m-0 leading-tight text-[#eee]">Native 8-Bit Programmierung und Anwendungen ohne Emulation.</p>
  </div>

  <div v-click class="bg-[#111] p-4 rounded-none border-2 border-[#ED9055] shadow-[4px_4px_0_#E74E52] hover:-translate-y-[2px] hover:-translate-x-[2px] hover:shadow-[6px_6px_0_#E74E52] transition-all duration-150">
    <div class="flex items-center gap-3 mb-3 text-[#30B2A1]">
      <div class="i-carbon-education text-3xl"></div>
      <h3 class="m-0 font-bold uppercase" style="font-family: 'Press Start 2P', monospace; font-size: 0.6rem; line-height: 1.4; color: #30B2A1;">Bildung</h3>
    </div>
    <p class="text-sm opacity-90 m-0 leading-tight text-[#eee]">Hardwarenahe Programmierung mit Z80 Assembler oder exzellentem BBC-Basic.</p>
  </div>

  <div v-click class="bg-[#111] p-4 rounded-none border-2 border-[#ED9055] shadow-[4px_4px_0_#E74E52] hover:-translate-y-[2px] hover:-translate-x-[2px] hover:shadow-[6px_6px_0_#E74E52] transition-all duration-150">
    <div class="flex items-center gap-3 mb-3 text-[#E74E52]">
      <div class="i-carbon-micro-test text-3xl"></div>
      <h3 class="m-0 font-bold uppercase" style="font-family: 'Press Start 2P', monospace; font-size: 0.6rem; line-height: 1.4; color: #E74E52;">Embedded & Maker</h3>
    </div>
    <p class="text-sm opacity-90 m-0 leading-tight text-[#eee]">Low-Level Hardware-Hacking und Microcontroller-Entwicklung (eZ80 + ESP32).</p>
  </div>
</div>

<div v-click class="mt-8 bg-[#111] p-4 rounded-none border-2 border-[#ED9055] shadow-[4px_4px_0_#30B2A1] flex flex-row items-center justify-between max-h-32 hover:-translate-y-[2px] hover:-translate-x-[2px] hover:shadow-[6px_6px_0_#30B2A1] transition-all duration-150">
  <div class="pl-2">
    <div class="flex items-center gap-4 mb-2 text-[#30B2A1]">
      <div class="i-carbon-game-wireless text-3xl"></div>
      <h3 class="m-0 font-bold uppercase" style="font-family: 'Press Start 2P', monospace; font-size: 0.8rem; color: #30B2A1;">8-bit Gaming Console</h3>
    </div>
    <p class="text-sm opacity-90 m-0 leading-tight text-[#eee]">Direkter TV-Anschluss, 9-Pin Joystick-Ports und physikalisches Konsolensystem im Console8-Gehäuse. Einfache Portierung von bestehenden 8-Bit Spielen.</p>
  </div>
  <div class="h-20 flex items-center pr-2">
    <img src="/Console8_Enclosure_on_stand.jpg" class="h-full object-contain rounded-none border border-[#666]" alt="Console8 Enclosure">
  </div>
</div>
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
  Der klassische Z80 scheiterte beim Hochtakten physikalisch an seinem internen Phasengenerator: Er nutzte simple Gatterlaufzeiten, deren Toleranzen sich bei schnellen Taktzyklen überschnitten und Abstürze provozierten. Der moderne eZ80 löst diesen Flaschenhals durch sauberes Pipelining und erreicht stabile 50 MHz.

</v-clicks>
---
layout: image-right
image: /1-bernardo-kastrup-fotor-202406051451.jpg
title: Über AgonLight
---

# Das Projekt AGON™

<v-clicks class="text-sm space-y-3 pr-4 -mt-2">

- <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">The Byte Attic</span><br>
  • Initiiert 2022 von Bernardo Kastrup<br>
  • Klassisches Bare-Metal-Computer-Design

- <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Platform Agon</span><br>
  • Umfassendes Open-Source-Ökosystem<br>
  • Hardware-Schematics & Firmware 100% quelloffen

- <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Vom Hacker zum Standard</span><br>
  • Evolution vom DIY-Projekt zur Massenfertigung<br>
  • Kommerzielle Lizenzfertigung (z.B. Olimex, Console8)

- <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Keine Simulation</span><br>
  • Native physikalische Hardware (kein SoC-Emulator)<br>
  • Instant-Boot in Millisekunden direkt ins interne BASIC

</v-clicks>
---
layout: image-right
image: /sc691-assembled-c-w600-2-1.webp
backgroundSize: contain
title: Andere 8-Bit Systeme
---

# Abgrenzung zu 8-bit Maker-Boards
<v-clicks class="pr-2 -mt-2">

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Der Maker-Baukasten</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Kits wie RC2014 oder SC691 (Bild) sind modulare Bausätze.<br>
    Komponenten werden Stück für Stück via Backplane aufgesteckt.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Der "Headless" Fokus</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Meistens existiert keine eigene Grafikausgabe direkt am Board.<br>
    Steuerung erfolgt über ein serielles Emulator-Terminal am PC.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Autarkie des AgonLight</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Das AgonLight bringt sein klassisches Terminal nativ mit.<br>
    Monitor und Tastatur einfach direkt am Board anschließen.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">All-in-one</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Sound, RAM und VGA sind beim AgonLight komplett integriert.<br>
    Ein "Ready-to-use" Heimcomputer ohne fehleranfällige Busse.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Philosophie: Determinismus</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Maker-Boards arbeiten wie Schweizer Uhrwerke (taktgenaues Cycle-Counting).<br>
    Das AgonLight verhält sich durch seine Dual-CPU asynchron (Nicht-Determinismus).
  </div>
</div>

</v-clicks>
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
---
layout: center
class: text-center
title: Grafik-Pipeline Live Demo
---

# Grafik-Pipeline in Aktion
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-6">Die Quark-Engine in der Praxis</h2>

<div class="flex justify-center mt-6">
  <div class="p-2 border-2 border-[#152e59] bg-[#050b1a] shadow-[8px_8px_0_#30B2A1]">
    <iframe width="640" height="360" src="https://www.youtube.com/embed/VRQPftkXF1Q?start=25" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
  </div>
</div>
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
---
layout: center
class: text-center
title: Architektonische Grenzen
---

# Architektonische Grenzen
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-2">AgonLight vs. Hardware-Spezialisierung (z.B. PC Engine)</h2>

<div class="grid grid-cols-2 gap-12 pt-6 text-left">

<div>

## Rohe CPU-Gewalt (Agon)

<v-clicks class="pt-4">

<div class="mb-5">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Prozessor-Übermacht</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Der eZ80 deklassiert klassische Konsolen bei purer Rechenkraft.<br>
    Massiver Vorteil für komplexe KI, Mathe und Spiellogik.
  </div>
</div>

<div class="mb-5">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Gigantischer Arbeitsspeicher</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Satte 512 KB RAM (Die PC Engine hatte anfangs oft nur 8 KB).<br>
    Ganze Spielwelten passen in den Speicher ohne Nachladen.
  </div>
</div>

<div class="mb-5">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Der Flaschenhals</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Der Z80 muss alle Sprite-Updates <strong class="text-white">seriell</strong> an den ESP schicken.<br>
    Das kostet viel CPU-Zeit bei bildschirmfüllender Arcade-Action.
  </div>
</div>

</v-clicks>

</div>

<div>

## Spezialisierung (Konsole)

<v-clicks class="pt-4">

<div class="mb-5">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Latenzfreie Grafik-Action</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Konsolen nutzen breite, absolut latenzfreie parallele Busse.<br>
    64 bunte Sprites flitzen verzögerungsfrei über den Schirm.
  </div>
</div>

<div class="mb-5">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Hardware-Spezialisierung</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Chips, ROM-Cartridges und VRAM sind perfekt abgestimmt.<br>
    Keine Kommunikationsprotokolle zwischen CPU und Grafik.
  </div>
</div>

<div class="mb-5">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Fazit: Top-Games?</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Der AgonLight ist ein massiv übermotorisierter <strong class="text-white">Allrounder</strong>.<br>
    Für reine Arcade-Perfektion fehlt jedoch der parallele Grafik-Bus.
  </div>
</div>

</v-clicks>

</div>

</div>
---
layout: center
class: text-center
title: Praxisanwendungen
---

# Wofür nutzt man das AgonLight?
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-6">Meine Projektideen</h2>

<v-clicks class="text-left max-w-2xl mx-auto -mt-2">

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Next-Gen 8-Bit Spiele</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Stabile 60 FPS, 64-Farb-Palette und clever genutzte Hardware-Sprites.<br>
    Ermöglicht bei guter Optimierung flüssige Action auf einem Niveau zwischen C64 und PC-Engine.
    <br>Prädestiniert für 3D-Wireframes, Strategiespiele, Adventures.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Instant-On Heimkonsole</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Der radikale Gegenentwurf zum emulierten Raspberry Pi-Setup.<br>
    Pures Bare-Metal-Feeling: Strom an, keine Bootzeit, direktes Erlebnis.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Lern- und Sensorprojekte</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Sensorik / Aktoren direkt über GPIO mit Assembler oder in Basic ansteuern.<br>
    Ideal, um "verständliche" Assembler- oder Basic-Logik von Grund auf zu lernen.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">IoT & Heimautomatisierung</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Ausfallsichere Relais-Steuerung oder Raumüberwachung.<br>
    Dank des simplen Prozessorfokus extrem verlässlich und vorhersehbar.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Retro-BBS & Online-Terminals</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Der ESP32 befähigt den Z80 "unsichtbar" zur Kommunikation via WLAN.<br>
    Perfekt als klassischer Telnet-Client, Mailbox-System oder Chat-Node.
  </div>
</div>

</v-clicks>
---
layout: center
class: text-center
title: Die Zukunft der Agon-Plattform
---

# Zukunfts Ausblick: Agon-Plattform
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-2">Warum es keinen direkten Hardware-Nachfolger geben wird</h2>

<div class="grid grid-cols-2 gap-12 pt-6 text-left">

<div>

## Hardware-Stränge

<v-clicks class="pt-4">

<div class="mb-5">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Kein "Agon Light 3"</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Die Grund-Hardware ist ausgereift und extrem potent.<br>
    Die Plattform wird primär durch Peripherie & Software skaliert.
  </div>
</div>

<div class="mb-5">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Offizielle Hardware-Zweige</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    ORIGINS: Die empfohlene Referenzplatine von Kastrup.<br>
    Console8: 3D-Druck Retro-Konsole mit Erweiterungsports.<br>
    Agon light 2: Der günstige Maker-Ableger von Olimex.
  </div>
</div>

<div class="mb-5">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Exkurs: Cerberus 2100</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Der Erfinder tüftelt bereits: Ein neues Lehrsystem, das Z80<br>
    und den 6502 (Apple/C64) auf einer einzigen Platine vereint!
  </div>
</div>

</v-clicks>

</div>

<div>

## Software-Evolution

<v-clicks class="pt-4">

<div class="mb-5">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Agon MOS & VDP Updates</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Gigantische Sprünge im Betriebssystem (M.O.S.).<br>
    Updates via SD-Karte ohne spezielle Zilog-Kabel flashbar.
  </div>
</div>

<div class="mb-5">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Moderne C/C++ Toolchains</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Weg vom reinen BASIC: Voll funktionsfähige Compiler (CE Dev).<br>
    Komplexe native eZ80-Spiele können nun in C geschrieben werden.
  </div>
</div>

<div class="mb-5">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Betriebssystem-Ports (CP/M)</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Riesige Bibliothek: Native Portierungen von <strong class="text-white">CP/M 2.2</strong> OS.<br>
    Verwandelt Agon in eine rasend schnelle CP/M-Workstation.
  </div>
</div>

</v-clicks>

</div>

</div>
---
layout: center
class: text-center
title: Vielen Dank!
---

# Vielen Dank!

## Fragen?

<div class="pt-12">
  <span class="text-6xl opacity-50">
    💻
  </span>
</div>

<div class="pt-8 text-sm opacity-75">
  AgonLight Grafik-Pipeline Entwicklung<br/>
  2026<br/>
  <span class="text-xs">8-Bit trifft Moderne</span>
</div>