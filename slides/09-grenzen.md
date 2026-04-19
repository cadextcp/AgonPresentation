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
