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
