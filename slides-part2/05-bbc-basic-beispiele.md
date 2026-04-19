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
