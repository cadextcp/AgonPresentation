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
