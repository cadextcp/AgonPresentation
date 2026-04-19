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
