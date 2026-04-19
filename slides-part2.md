---
layout: center
class: text-center
title: Countdown
---

<div class="countdown-container">
  <div class="countdown-subtitle">Die Praesentation beginnt in</div>
  <div class="countdown-timer">
    <span class="countdown-digit" style="--i:0">{{ minutes }}</span>
    <span class="countdown-colon">:</span>
    <span class="countdown-digit" style="--i:1">{{ seconds }}</span>
  </div>
  <div class="countdown-label">
    <span class="label-min">MINUTEN</span>
    <span class="label-spacer"></span>
    <span class="label-sec">SEKUNDEN</span>
  </div>
  <div class="countdown-bar-track">
    <div class="countdown-bar-fill" :style="{ width: (totalSeconds / (20*60) * 100) + '%' }"></div>
  </div>
  <div class="countdown-footer">
    <span class="footer-glow">AgonLight &ndash; Programmierung des 8-Bit Computers</span>
  </div>
</div>

<script setup>
import { ref, onMounted, onUnmounted, computed } from 'vue'

const totalSeconds = ref(20 * 60)
let interval = null

const minutes = computed(() => Math.floor(totalSeconds.value / 60).toString().padStart(2, '0'))
const seconds = computed(() => (totalSeconds.value % 60).toString().padStart(2, '0'))

onMounted(() => {
  interval = setInterval(() => {
    if (totalSeconds.value > 0) totalSeconds.value--
  }, 1000)
})

onUnmounted(() => {
  if (interval) clearInterval(interval)
})
</script>

<style>
.countdown-container {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 0.5rem;
}

.countdown-subtitle {
  font-family: 'Press Start 2P', monospace;
  font-size: 0.8rem;
  letter-spacing: 2px;
  text-transform: uppercase;
  animation: subtitle-glow 3s ease-in-out infinite;
}

@keyframes subtitle-glow {
  0%, 100% { color: #30B2A1; text-shadow: 0 0 10px rgba(48,178,161,0.5); }
  33% { color: #ED9055; text-shadow: 0 0 10px rgba(237,144,85,0.5); }
  66% { color: #E74E52; text-shadow: 0 0 10px rgba(231,78,82,0.5); }
}

.countdown-timer {
  display: flex;
  align-items: center;
  gap: 0.5rem;
  margin: 1rem 0;
}

.countdown-digit {
  font-family: 'Press Start 2P', monospace;
  font-size: 5rem;
  line-height: 1;
  padding: 0.5rem 1rem;
  background: #111;
  border: 3px solid;
  animation: digit-color 4s ease-in-out infinite;
  animation-delay: calc(var(--i) * -2s);
}

@keyframes digit-color {
  0%, 100% {
    color: #30B2A1;
    border-color: #30B2A1;
    box-shadow: 6px 6px 0 #E74E52, 0 0 30px rgba(48,178,161,0.3);
    text-shadow: 0 0 20px rgba(48,178,161,0.6);
  }
  33% {
    color: #ED9055;
    border-color: #ED9055;
    box-shadow: 6px 6px 0 #30B2A1, 0 0 30px rgba(237,144,85,0.3);
    text-shadow: 0 0 20px rgba(237,144,85,0.6);
  }
  66% {
    color: #E74E52;
    border-color: #E74E52;
    box-shadow: 6px 6px 0 #ED9055, 0 0 30px rgba(231,78,82,0.3);
    text-shadow: 0 0 20px rgba(231,78,82,0.6);
  }
}

.countdown-colon {
  font-family: 'Press Start 2P', monospace;
  font-size: 4rem;
  animation: colon-blink 1s step-end infinite;
  color: #eee;
}

@keyframes colon-blink {
  0%, 100% { opacity: 1; }
  50% { opacity: 0.2; }
}

.countdown-label {
  display: flex;
  align-items: center;
  gap: 0;
  width: 420px;
  font-family: 'Press Start 2P', monospace;
  font-size: 0.5rem;
  color: #666;
  letter-spacing: 2px;
}

.label-min {
  width: 50%;
  text-align: center;
}
.label-spacer {
  width: 2rem;
}
.label-sec {
  width: 50%;
  text-align: center;
}

.countdown-bar-track {
  width: 420px;
  height: 6px;
  background: #222;
  border: 1px solid #444;
  margin-top: 1rem;
  overflow: hidden;
}

.countdown-bar-fill {
  height: 100%;
  transition: width 1s linear;
  animation: bar-color 4s ease-in-out infinite;
}

@keyframes bar-color {
  0%, 100% { background: #30B2A1; box-shadow: 0 0 8px rgba(48,178,161,0.6); }
  33% { background: #ED9055; box-shadow: 0 0 8px rgba(237,144,85,0.6); }
  66% { background: #E74E52; box-shadow: 0 0 8px rgba(231,78,82,0.6); }
}

.countdown-footer {
  margin-top: 1.5rem;
  font-family: 'Press Start 2P', monospace;
  font-size: 0.55rem;
  letter-spacing: 1px;
}

.footer-glow {
  animation: footer-color 6s ease-in-out infinite;
}

@keyframes footer-color {
  0%, 100% { color: #E74E52; text-shadow: 0 0 8px rgba(231,78,82,0.4); }
  50% { color: #30B2A1; text-shadow: 0 0 8px rgba(48,178,161,0.4); }
}
</style>

---
theme: default
controls: false
colorSchema: dark
title: AgonLight Programmierung
---

# AgonLight

## Programmierung des 8-Bit Computers

<div class="text-2xl font-light pt-8" style="color: #30B2A1; font-family: 'Press Start 2P', monospace;">
  Alexander Voelskow
</div>

<div class="text-xl opacity-75 pt-4" style="color: #E74E52; font-family: 'Press Start 2P', monospace;">
  Retro Computer Dresden e.V. 2026
</div>

<div class="text-sm opacity-50 pt-2" style="color: #ED9055; font-family: 'Press Start 2P', monospace;">
  Teil 2: Hands-On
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
layout: default
title: Entwicklungsumgebung
---

# Entwicklungsumgebung
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-6">Was braucht man zum Programmieren?</h2>

<div class="grid grid-cols-2 gap-12 pt-4 text-left">

<div>

## Minimal-Setup

<v-clicks class="pt-4">

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Das Board selbst</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    AgonLight 2, Agon Origins oder Console8.<br>
    USB-C Kabel fuer Stromversorgung (5V).
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Peripherie</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    PS/2-Tastatur (oder USB mit Adapter).<br>
    VGA-Monitor oder VGA-zu-HDMI-Konverter.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">MicroSD-Karte</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    FAT32 formatiert &ndash; der zentrale Datentraeger.<br>
    Programme werden als .bas / .bin Dateien gespeichert.
  </div>
</div>

</v-clicks>

</div>

<div>

## PC-seitige Tools

<v-clicks class="pt-4">

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Texteditor</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Beliebiger Editor (VS Code, Notepad++, vim).<br>
    BBC BASIC Syntax-Highlighting verfuegbar.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Agon-Firmware</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Aktuelles MOS + VDP auf die SD-Karte flashen.<br>
    Console8 Firmware empfohlen (auch fuer Agon Light 2).
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Optional: Serielles Terminal</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    USB-Serial-Verbindung fuer Debug-Ausgaben.<br>
    Putty, Tera Term oder Screen (Linux/Mac).
  </div>
</div>

</v-clicks>

</div>

</div>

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

---
layout: default
title: BBC BASIC Einstieg
---

# BBC BASIC auf dem Agon
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-6">Der integrierte Interpreter</h2>

<div class="grid grid-cols-2 gap-12 pt-2 text-left">

<div>

## Ueberblick

<v-clicks class="pt-3">

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">BBC BASIC (Z80)</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Portierung von R.T. Russell (der Original-Autor!).<br>
    Einer der schnellsten BASIC-Interpreter ueberhaupt.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Strukturiertes BASIC</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    PROC/FN, WHILE/ENDWHILE, IF/THEN/ELSE/ENDIF.<br>
    Kein Spaghetti-Code noetig &ndash; sauber wie Pascal.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Inline-Assembler</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Z80/eZ80 Assembly direkt im BASIC-Code moeglich.<br>
    Perfekte Bruecke zwischen Hochsprache und Hardware.
  </div>
</div>

</v-clicks>

</div>

<div>

## Schnellstart

<v-clicks class="pt-3">

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">BASIC starten</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed font-mono bg-[#111] p-2 border border-[#333]">
    <span style="color: #30B2A1;">&gt;</span> bbcbasic<br>
    <span style="color: #ED9055;">BBC BASIC (Z80) Version 5.00</span><br>
    <span style="color: #30B2A1;">&gt;</span>_
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Direkt-Modus</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Befehle ohne Zeilennummern werden sofort ausgefuehrt.<br>
    Ideal zum schnellen Testen und Experimentieren.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Programm-Modus</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Mit Zeilennummern wird Code als Programm gespeichert.<br>
    <code class="text-[#ED9055]">RUN</code> startet, <code class="text-[#ED9055]">LIST</code> zeigt, <code class="text-[#ED9055]">SAVE</code> sichert das Programm.
  </div>
</div>

</v-clicks>

</div>

</div>

---
layout: default
title: BBC BASIC Codebeispiele
---

# BBC BASIC in der Praxis
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-4">Codebeispiele</h2>

<div class="grid grid-cols-2 gap-8 pt-2 text-left">

<div>

<v-clicks>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Hello World</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #ED9055;">10</span> <span style="color: #30B2A1;">PRINT</span> "Hello AgonLight!"<br>
    <span style="color: #ED9055;">20</span> <span style="color: #30B2A1;">END</span>
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Schleifen & Variablen</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #ED9055;">10</span> <span style="color: #30B2A1;">FOR</span> i% = 1 <span style="color: #30B2A1;">TO</span> 10<br>
    <span style="color: #ED9055;">20</span> &nbsp;&nbsp;<span style="color: #30B2A1;">PRINT</span> "Zahl: "; i%<br>
    <span style="color: #ED9055;">30</span> <span style="color: #30B2A1;">NEXT</span> i%
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Prozeduren (strukturiert)</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #ED9055;">10</span> <span style="color: #30B2A1;">PROCgruss</span>("Agon")<br>
    <span style="color: #ED9055;">20</span> <span style="color: #30B2A1;">END</span><br>
    <span style="color: #ED9055;">30</span> :<br>
    <span style="color: #ED9055;">40</span> <span style="color: #30B2A1;">DEF PROCgruss</span>(name$)<br>
    <span style="color: #ED9055;">50</span> &nbsp;&nbsp;<span style="color: #30B2A1;">PRINT</span> "Hallo, "; name$; "!"<br>
    <span style="color: #ED9055;">60</span> <span style="color: #30B2A1;">ENDPROC</span>
  </div>
</div>

</v-clicks>

</div>

<div>

<v-clicks>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Tastatur-Eingabe</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #ED9055;">10</span> <span style="color: #30B2A1;">INPUT</span> "Dein Name: " name$<br>
    <span style="color: #ED9055;">20</span> <span style="color: #30B2A1;">PRINT</span> "Hi, "; name$<br>
    <span style="color: #ED9055;">30</span> key% = <span style="color: #30B2A1;">INKEY</span>(100)<br>
    <span style="color: #ED9055;">40</span> <span style="color: #30B2A1;">IF</span> key% = 27 <span style="color: #30B2A1;">THEN END</span>
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Datei-Operationen</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #ED9055;">10</span> f% = <span style="color: #30B2A1;">OPENOUT</span> "test.txt"<br>
    <span style="color: #ED9055;">20</span> <span style="color: #30B2A1;">PRINT#</span>f%, "Hallo SD-Karte!"<br>
    <span style="color: #ED9055;">30</span> <span style="color: #30B2A1;">CLOSE#</span>f%
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Speichern & Laden</span>
  <div class="text-[0.65rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #30B2A1;">SAVE</span> "meinprog.bas"<br>
    <span style="color: #30B2A1;">LOAD</span> "meinprog.bas"<br>
    <span style="color: #30B2A1;">CHAIN</span> "meinprog.bas" <span style="color: #666;">: REM Laden+Run</span>
  </div>
</div>

</v-clicks>

</div>

</div>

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

---
layout: default
title: Inline-Assembler
---

# Inline-Assembler
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-4">Z80/eZ80 Assembly direkt in BBC BASIC</h2>

<div class="grid grid-cols-2 gap-8 pt-2 text-left">

<div>

<v-clicks>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Das Prinzip</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    BBC BASIC hat einen vollstaendigen Z80-Assembler eingebaut.<br>
    Kein externer Compiler noetig &ndash; Code wird direkt assembliert.<br>
    Perfekt fuer zeitkritische Routinen in BASIC-Programmen.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Syntax</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Assembler-Block wird mit eckigen Klammern eingeleitet.<br>
    <code class="text-[#30B2A1]">DIM code% 100</code> reserviert Speicher.<br>
    <code class="text-[#30B2A1]">P%=code%</code> setzt den Programmzaehler.
  </div>
</div>

<div class="mb-4">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Two-Pass Assembly</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-relaxed">
    Pass 1 (OPT 0): Adressen berechnen, kein Code erzeugen.<br>
    Pass 2 (OPT 3): Fertigen Maschinencode schreiben.
  </div>
</div>

</v-clicks>

</div>

<div>

<v-clicks>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Beispiel: Speicher fuellen</span>
  <div class="text-[0.60rem] opacity-90 mt-1 font-mono bg-[#111] p-3 border border-[#333] leading-relaxed">
    <span style="color: #ED9055;">10</span> <span style="color: #30B2A1;">DIM</span> code% 50 &nbsp;<span style="color: #666;">: REM 50 Bytes reservieren</span><br>
    <span style="color: #ED9055;">20</span> <span style="color: #30B2A1;">FOR</span> pass% = 0 <span style="color: #30B2A1;">TO</span> 3 <span style="color: #30B2A1;">STEP</span> 3<br>
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">: REM Two-Pass (0+3)</span><br>
    <span style="color: #ED9055;">30</span> &nbsp;&nbsp;P% = code% &nbsp;<span style="color: #666;">: REM PC setzen</span><br>
    <span style="color: #ED9055;">40</span> &nbsp;&nbsp;[ &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">: REM ASM-Block Start</span><br>
    <span style="color: #ED9055;">50</span> &nbsp;&nbsp;<span style="color: #30B2A1;">OPT</span> pass%<br>
    <span style="color: #ED9055;">60</span> &nbsp;&nbsp;LD A, 42 &nbsp;&nbsp;&nbsp;<span style="color: #666;">\\ Fuellwert = 42</span><br>
    <span style="color: #ED9055;">70</span> &nbsp;&nbsp;LD HL, &40000 <span style="color: #666;">\\ Zieladresse</span><br>
    <span style="color: #ED9055;">80</span> &nbsp;&nbsp;LD B, 100 &nbsp;&nbsp;<span style="color: #666;">\\ 100x wiederholen</span><br>
    <span style="color: #ED9055;">90</span> &nbsp;&nbsp;.loop<br>
    <span style="color: #ED9055;">100</span> &nbsp;LD (HL), A &nbsp;<span style="color: #666;">\\ A -> Speicher</span><br>
    <span style="color: #ED9055;">110</span> &nbsp;INC HL &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">\\ naechste Adresse</span><br>
    <span style="color: #ED9055;">120</span> &nbsp;DJNZ loop &nbsp;&nbsp;<span style="color: #666;">\\ B--, loop wenn B!=0</span><br>
    <span style="color: #ED9055;">130</span> &nbsp;RET &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">\\ zurueck zu BASIC</span><br>
    <span style="color: #ED9055;">140</span> &nbsp;] &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">: REM ASM-Block Ende</span><br>
    <span style="color: #ED9055;">150</span> <span style="color: #30B2A1;">NEXT</span> pass% &nbsp;&nbsp;<span style="color: #666;">: REM naechster Pass</span><br>
    <span style="color: #ED9055;">160</span> <span style="color: #30B2A1;">CALL</span> code% &nbsp;&nbsp;<span style="color: #666;">: REM Code ausfuehren!</span>
  </div>
</div>

</v-clicks>

</div>

</div>

---
layout: default
title: Vergleich BBC BASIC vs ZX81
---

# Gleicher Z80-Code &ndash; zwei Welten
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-2">BBC BASIC (Agon) vs. Sinclair BASIC (ZX81)</h2>

<div class="grid grid-cols-2 gap-5 pt-1 text-left">

<div>

<div class="mb-2">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">BBC BASIC &ndash; Agon</span>
  <div class="text-[0.55rem] opacity-90 mt-1 font-mono bg-[#111] p-2 border-2 border-[#30B2A1] leading-[1.45]">
    <span style="background: rgba(237,144,85,0.2); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #30B2A1;">DIM</span> code% 50 &nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">: REM 50 Bytes Speicher reservieren</span></span>
    <span style="background: rgba(237,144,85,0.2); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #30B2A1;">FOR</span> p%=0 <span style="color: #30B2A1;">TO</span> 3 <span style="color: #30B2A1;">STEP</span> 3 <span style="color: #666;">: REM Two-Pass Schleife</span></span>
    <span style="background: rgba(237,144,85,0.2); display:block; padding: 0 2px; margin: 0 -2px;">&nbsp;&nbsp;P%=code% &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">: REM Programmzaehler setzen</span></span>
    <span style="background: rgba(237,144,85,0.2); display:block; padding: 0 2px; margin: 0 -2px;">&nbsp;&nbsp;[<span style="color: #30B2A1;">OPT</span> p% &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">: REM Assembler-Block oeffnen</span></span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;">&nbsp;&nbsp;LD A, 42 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">\\ Fuellwert 42 in Register A</span></span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;">&nbsp;&nbsp;LD HL, &40000 &nbsp;&nbsp;<span style="color: #666;">\\ Startadresse in HL laden</span></span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;">&nbsp;&nbsp;LD B, 100 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">\\ Schleifenzaehler = 100</span></span>
    <span style="background: rgba(231,78,82,0.2); display:block; padding: 0 2px; margin: 0 -2px;">&nbsp;&nbsp;<strong style="color:#E74E52;">.loop</strong> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">\\ Sprungmarke definieren</span></span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;">&nbsp;&nbsp;LD (HL), A &nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">\\ Wert an Adresse schreiben</span></span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;">&nbsp;&nbsp;INC HL &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">\\ naechste Speicherstelle</span></span>
    <span style="background: rgba(231,78,82,0.2); display:block; padding: 0 2px; margin: 0 -2px;">&nbsp;&nbsp;DJNZ <strong style="color:#E74E52;">loop</strong> &nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">\\ B-1, springe wenn B&ne;0</span></span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;">&nbsp;&nbsp;RET &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">\\ zurueck zu BASIC</span></span>
    <span style="background: rgba(237,144,85,0.2); display:block; padding: 0 2px; margin: 0 -2px;">&nbsp;&nbsp;] : <span style="color: #30B2A1;">NEXT</span> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">: REM ASM-Ende, naechster Pass</span></span>
    <span style="background: rgba(237,144,85,0.2); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #30B2A1;">CALL</span> code% &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">: REM Maschinencode ausfuehren</span></span>
  </div>
</div>

</div>

<div>

<div class="mb-2">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Sinclair BASIC &ndash; ZX81</span>
  <div class="text-[0.55rem] opacity-90 mt-1 font-mono bg-[#111] p-2 border-2 border-[#E74E52] leading-[1.45]">
    <span style="background: rgba(237,144,85,0.2); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">1</span> <span style="color: #30B2A1;">REM</span> XXXXXXXXXXXX <span style="color: #666;">; 12 Platzhalter fuer Code</span></span>
    <span style="background: rgba(237,144,85,0.2); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">10</span> <span style="color: #30B2A1;">FOR</span> I=0 <span style="color: #30B2A1;">TO</span> 11 &nbsp;<span style="color: #666;">; 12 Bytes durchlaufen</span></span>
    <span style="background: rgba(237,144,85,0.2); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">20</span> <span style="color: #30B2A1;">READ</span> B &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">; naechstes Byte aus DATA</span></span>
    <span style="background: rgba(237,144,85,0.2); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">30</span> <span style="color: #30B2A1;">POKE</span> 16514+I,B &nbsp;<span style="color: #666;">; Byte ins REM schreiben</span></span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">40</span> <span style="color: #30B2A1;">NEXT</span> I</span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">50</span> <span style="color: #30B2A1;">DATA</span> 62,42 &nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">; Lade 42 in Register A</span></span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">60</span> <span style="color: #30B2A1;">DATA</span> 33,0,125 &nbsp;&nbsp;<span style="color: #666;">; Lade Adresse 32000 in HL</span></span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">70</span> <span style="color: #30B2A1;">DATA</span> 6,100 &nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">; Setze Zaehler auf 100</span></span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">80</span> <span style="color: #30B2A1;">DATA</span> 119 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">; Schreibe A an Adresse HL</span></span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">90</span> <span style="color: #30B2A1;">DATA</span> 35 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">; Erhoehe HL um 1</span></span>
    <span style="background: rgba(231,78,82,0.2); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">100</span> <span style="color: #30B2A1;">DATA</span> 16,<strong style="color:#E74E52;">252</strong> &nbsp;&nbsp;<span style="color: #666;">; B-1, springe <strong>-4</strong> zurueck</span></span>
    <span style="background: rgba(48,178,161,0.15); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">110</span> <span style="color: #30B2A1;">DATA</span> 201 &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">; Kehre zu BASIC zurueck</span></span>
    <span style="background: rgba(237,144,85,0.2); display:block; padding: 0 2px; margin: 0 -2px;"><span style="color: #ED9055;">120</span> <span style="color: #30B2A1;">PRINT USR</span> 16514 <span style="color: #666;">; Maschinencode ausfuehren</span></span>
    <span style="display:block; padding: 0 2px;">&nbsp;</span>
  </div>
</div>

</div>

</div>

<v-click>

<div class="mt-2 bg-[#111] p-2 border border-[#333] text-[0.55rem] font-mono">
  <div class="grid grid-cols-4 gap-x-4 gap-y-0 leading-snug">
    <div><span style="color: #30B2A1;">LD A,</span><span style="color: #eee;">n</span> <span style="color: #666;">&ndash; Lade n in Reg. A</span></div>
    <div><span style="color: #30B2A1;">LD HL,</span><span style="color: #eee;">nn</span> <span style="color: #666;">&ndash; Lade 16-Bit Adr.</span></div>
    <div><span style="color: #30B2A1;">LD B,</span><span style="color: #eee;">n</span> <span style="color: #666;">&ndash; Setze Zaehler auf n</span></div>
    <div><span style="color: #30B2A1;">LD (HL),A</span> <span style="color: #666;">&ndash; Schreibe A in RAM</span></div>
    <div><span style="color: #30B2A1;">INC HL</span> <span style="color: #666;">&ndash; Erhoehe Adresse +1</span></div>
    <div><span style="color: #E74E52;">DJNZ </span><span style="color: #eee;">lbl</span> <span style="color: #666;">&ndash; Dekr. B, spring &ne;0</span></div>
    <div><span style="color: #30B2A1;">RET</span> <span style="color: #666;">&ndash; Kehre zu BASIC zurueck</span></div>
    <div><span style="color: #ED9055;">.</span><span style="color: #eee;">lbl</span> <span style="color: #666;">&ndash; Definiere Sprungmarke</span></div>
    <div><span style="color: #ED9055;">DIM </span><span style="color: #eee;">var sz</span> <span style="color: #666;">&ndash; Reserviere sz Bytes</span></div>
    <div><span style="color: #ED9055;">CALL </span><span style="color: #eee;">adr</span> <span style="color: #666;">&ndash; Rufe Code bei adr</span></div>
    <div><span style="color: #ED9055;">DATA </span><span style="color: #eee;">n,n,...</span> <span style="color: #666;">&ndash; Lege Bytes ab</span></div>
    <div><span style="color: #ED9055;">POKE </span><span style="color: #eee;">adr,n</span> <span style="color: #666;">&ndash; Schreibe n an adr</span></div>
    <div><span style="color: #ED9055;">OPT </span><span style="color: #eee;">n</span> <span style="color: #666;">&ndash; Setze Pass (0 od. 3)</span></div>
    <div><span style="color: #ED9055;">P%=</span><span style="color: #eee;">adr</span> <span style="color: #666;">&ndash; Setze Programmzaehler</span></div>
    <div><span style="color: #ED9055;">USR </span><span style="color: #eee;">adr</span> <span style="color: #666;">&ndash; Rufe Code, gibt BC</span></div>
    <div><span style="color: #ED9055;">REM </span><span style="color: #eee;">xxx</span> <span style="color: #666;">&ndash; Kommentar / Speicher</span></div>
  </div>
</div>

<div class="grid grid-cols-3 gap-3 mt-2 text-[0.55rem]">
  <div class="bg-[#111] px-2 py-1 border-l-3 border-[#ED9055]">
    <span style="background: rgba(237,144,85,0.25); padding: 0 3px;">Orange</span> Infrastruktur &ndash; DIM/CALL vs. REM/POKE/USR
  </div>
  <div class="bg-[#111] px-2 py-1 border-l-3 border-[#30B2A1]">
    <span style="background: rgba(48,178,161,0.2); padding: 0 3px;">Gruen</span> Gleicher Z80-Code &ndash; Mnemonics vs. Zahlen
  </div>
  <div class="bg-[#111] px-2 py-1 border-l-3 border-[#E74E52]">
    <span style="background: rgba(231,78,82,0.25); padding: 0 3px;">Rot</span> Labels vs. manueller Offset (<code>.loop</code> vs. <code>252</code>)
  </div>
</div>

</v-click>

---
layout: default
title: C/C++ Entwicklung
---

# C/C++ Entwicklung
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-2">Professionelle Toolchain fuer den eZ80</h2>

<div class="grid grid-cols-2 gap-8 pt-1 text-left">

<div>

<v-clicks>

<div class="mb-2">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">CE C/C++ Toolchain</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-snug">
    Open-Source Compiler basierend auf LLVM/eZ80-Clang.<br>
    Urspruenglich fuer den TI-84 CE Taschenrechner entwickelt.<br>
    Vollstaendig an die Agon-Plattform angepasst.
  </div>
</div>

<div class="mb-2">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">AgDev (Agon Development)</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-snug">
    Erweiterte Agon-Libraries und Linker-Setup.<br>
    Zugriff auf MOS API, VDP-Befehle und File-I/O.<br>
    Erzeugt direkt lauffaehige .bin Dateien.
  </div>
</div>

<div class="mb-2">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.55rem; line-height: 1.5;">Vorteile gegenueber BASIC</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-snug">
    Deutlich hoehere Ausfuehrungsgeschwindigkeit.<br>
    Struct-basierte Datenstrukturen und Pointer.<br>
    Groessere Projekte mit Header-Files und Modulen.
  </div>
</div>

</v-clicks>

</div>

<div>

<v-clicks>

<div class="mb-2">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Beispiel: Hello World in C</span>
  <div class="text-[0.60rem] opacity-90 mt-1 font-mono bg-[#111] p-2 border border-[#333] leading-relaxed">
    <span style="color: #30B2A1;">#include</span> &lt;stdio.h&gt;<br>
    <span style="color: #30B2A1;">#include</span> &lt;mos_api.h&gt;<br>
    <br>
    <span style="color: #ED9055;">int</span> <span style="color: #eee;">main</span>(<span style="color: #ED9055;">void</span>) {<br>
    &nbsp;&nbsp;printf(<span style="color: #30B2A1;">"Hello AgonLight!\n"</span>);<br>
    &nbsp;&nbsp;<span style="color: #ED9055;">return</span> 0;<br>
    }
  </div>
</div>

<div class="mb-2">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Build-Prozess</span>
  <div class="text-[0.60rem] opacity-90 mt-1 font-mono bg-[#111] p-2 border border-[#333] leading-snug">
    <span style="color: #30B2A1;">make</span> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">$ Kompilieren</span><br>
    <span style="color: #30B2A1;">cp</span> build/hello.bin /sd/ <span style="color: #666;">$ Auf SD kopieren</span><br>
    <span style="color: #30B2A1;">*</span> run hello.bin &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">$ Auf Agon starten</span>
  </div>
</div>

<div class="mb-2">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Verfuegbare Libraries</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-snug">
    stdio, stdlib, string, math (Standardlib).<br>
    mos_api.h, vdp_vdu.h, vdp_audio.h (Agon-spezifisch).
  </div>
</div>

</v-clicks>

</div>

</div>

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

---
layout: default
title: Ressourcen & Community
---

# Ressourcen & Community
<h2 class="text-xl opacity-75 font-light !mt-0 !mb-2">Wo findest du Hilfe und Inspiration?</h2>

<div class="grid grid-cols-2 gap-10 pt-2 text-left">

<div>

<v-clicks>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Offizielle Dokumentation</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-snug">
    AgonLight Wiki auf GitHub &ndash; umfassende Referenz.<br>
    VDP-Befehlsuebersicht, MOS API und Tutorials.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Discord Community</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-snug">
    Sehr aktive Agon-Community auf Discord.<br>
    Direkter Kontakt zu Firmware-Entwicklern.<br>
    Hilfe bei Problemen meist innerhalb von Stunden.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">The Byte Attic (YouTube)</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-snug">
    Kanal des Erfinders Bernardo Kastrup.<br>
    Hardware-Reviews, Tutorials und Neuigkeiten.
  </div>
</div>

</v-clicks>

</div>

<div>

<v-clicks>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #E74E52; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">GitHub Repositories</span>
  <div class="text-[0.60rem] opacity-90 mt-1 font-mono bg-[#111] p-2 border border-[#333] leading-relaxed">
    <span style="color: #30B2A1;">agon-vdp</span> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">-- VDP Firmware</span><br>
    <span style="color: #30B2A1;">agon-mos</span> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">-- MOS Firmware</span><br>
    <span style="color: #30B2A1;">AgDev</span> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<span style="color: #666;">-- C Toolchain</span><br>
    <span style="color: #30B2A1;">fab-agon-emu</span> &nbsp;&nbsp;<span style="color: #666;">-- Emulator</span><br>
    <span style="color: #30B2A1;">agon-bbc-basic</span> <span style="color: #666;">-- BBC BASIC</span>
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #ED9055; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Demoszene & Spiele</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-snug">
    Wachsende Bibliothek an Spielen und Demos.<br>
    Agon-Projekte auf itch.io verfuegbar.
  </div>
</div>

<div class="mb-3">
  <span class="font-bold uppercase" style="color: #30B2A1; font-family: 'Press Start 2P', monospace; font-size: 0.50rem; line-height: 1.5;">Wo kaufen?</span>
  <div class="text-[0.7rem] opacity-90 mt-1 leading-snug">
    Olimex (Agon Light 2): ab ~30 EUR.<br>
    The Byte Attic Shop (Origins): Premium-Board.<br>
    Console8: Komplettes Konsolen-Kit.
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

## Fragen? Jetzt Live-Demo?

<div class="pt-8">
  <span class="text-6xl opacity-50">
    >_
  </span>
</div>

<div class="pt-8 text-sm opacity-75">
  AgonLight Programmierung &ndash; Teil 2<br/>
  Retro Computer Dresden e.V. 2026<br/>
  <span class="text-xs">Code trifft Hardware</span>
</div>
