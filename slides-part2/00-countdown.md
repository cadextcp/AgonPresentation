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
