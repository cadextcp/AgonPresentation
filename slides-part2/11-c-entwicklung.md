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
