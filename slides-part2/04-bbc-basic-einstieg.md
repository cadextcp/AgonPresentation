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
