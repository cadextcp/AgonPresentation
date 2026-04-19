---
# https://slidev.com/
theme: default
class: text-center
highlighter: shiki
lineNumbers: false
info: |
  ## AgonLight - 8-Bit Goes Modern
drawings:
  persist: false
transition: slide-left
title: AgonLight - 8-Bit Goes Modern
mdc: true
---

# AgonLight - 8-Bit Goes Modern

<div class="text-6xl font-bold pt-8">
  🎮
</div>

## Retro-computing meets modern graphics development

<div class="pt-12">
  <span @click="$slidev.nav.next" class="px-2 py-1 rounded cursor-pointer bg-white bg-opacity-10 hover:bg-opacity-20">
    Press Space for next slide <carbon:arrow-right class="inline"/>
  </span>
</div>

<div class="abs-br m-6 flex gap-2">
  <span class="text-sm slidev-iconBtn opacity-50 !border-none !hover:text-white">
    <carbon-logo-github class="text-xl"/>
  </span>
</div>

<div class="abs-bl m-6 text-sm opacity-75">
  Graphics Pipeline Development<br/>
  2026
</div>

---
layout: image-right
image: /agon-light-top.webp
title: About AgonLight
---

# About AgonLight

## Platform & Architecture

<v-clicks>

- **Retro-computing Platform** - Modern hardware with classic design
- **eZ80 Processor** - The advanced Z80-compatible 8-bit processor
- **ESP32 Coprocessor** - Graphics acceleration & WiFi connectivity
- **Developer Focus** - Ideal for retro-programming enthusiasts

</v-clicks>

---
layout: center
class: text-center
title: Architecture
---

# Architecture

<div class="grid grid-cols-2 gap-4 pt-8">

<div>
## Hardware Components
</div>

<div>
## Software Architecture
</div>

</div>

<div class="grid grid-cols-2 gap-4 pt-4">

<div>

<v-clicks>

- **eZ80 CPU** - Up to 50 MHz clock speed
- **ESP32 Coprocessor** - Graphics accelerator & WiFi
- **Memory Management** - Efficient memory layout
- **I/O System** - Modern interfaces

</v-clicks>

</div>

<div>

<v-clicks>

- **Graphics Pipeline** - 3D rendering
- **Memory Management** - Dynamic allocation
- **Rendering Engine** - Hardware-supported
- **Driver Layer** - Abstraction layer

</v-clicks>

</div>

</div>

---
layout: image-left
image: /agon-light-top.webp
title: Graphics Pipeline Features
---

# Graphics Pipeline Features

## Rendering Capabilities

<v-clicks>

- **3D Rendering** - Real-time 3D graphics
- **Texture Mapping** - Affine texturing with subdivision
- **Transformations** - Matrix-based vertex transformations
- **Lighting** - Gouraud shading and flat shading
- **Vsync Synchronization** - Stable 60 FPS

</v-clicks>

---
layout: two-cols
title: Demos & Showcase
---

::default::

# Demos & Showcase

## Running Demos

<v-clicks>

- **Cube Demo** - Rotating 3D cube
- **Texture Mapping** - Textured surfaces
- **3D Models** - Complex geometry
- **Animations** - Animated scenes
- **Sprite System** - 2D sprites with hardware support

</v-clicks>

::right::

## Technical Highlights

<v-clicks>

- **Vsync-optimized** - No screen tearing
- **Memory-efficient** - Smart resource usage
- **Hardware-accelerated** - GPU-supported rendering
- **Real-time** - 60 FPS rendering
- **Cross-platform** - Runs on various AgonLight models

</v-clicks>

---
layout: center
class: text-center
title: Technical Details
---

# Technical Details

## Code Example: 3D Transformation

```c
// 3D Vertex Transformation (eZ80)
void transform_vertex(int16_t *v, int16_t m[3][3]) {
    int16_t x = v[0], y = v[1], z = v[2];
    v[0] = (m[0][0] * x + m[0][1] * y + m[0][2] * z) >> 8;
    v[1] = (m[1][0] * x + m[1][1] * y + m[1][2] * z) >> 8;
    v[2] = (m[2][0] * x + m[2][1] * y + m[2][2] * z) >> 8;
}

// Rotation around X-axis (Fixed-Point)
void rotate_x(int16_t *v, int16_t angle) {
    int16_t cos_a = cos_fp(angle);
    int16_t sin_a = sin_fp(angle);
    int16_t m[3][3] = {
        {FP_ONE, 0,      0     },
        {0,      cos_a, -sin_a },
        {0,      sin_a,  cos_a }
    };
    transform_vertex(v, m);
}
```

---
layout: image-right
image: /agon-light-top.webp
title: Performance & Optimization
---

# Performance & Optimization

## Benchmark Results

<v-clicks>

- **Frame Rate**: Constant 60 FPS with Vsync
- **Memory Usage**: < 32KB for complex scenes
- **Rendering Time**: < 16ms per frame
- **Triangle Count**: Up to 1000 visible triangles
- **Texture Resolution**: Up to 256x256 pixels

</v-clicks>

<div class="pt-4 text-sm opacity-75">

Tested on AgonLight Standard Edition with 512KB RAM

</div>

---
layout: two-cols
title: Developer Experience
---

::default::

# Developer Experience

## Challenges

<v-clicks>

- **Memory Limits** - Constrained RAM
- **Performance** - Optimization for limited resources
- **Hardware Constraints** - Limited GPU functions
- **Retro Compatibility** - Consider classic architecture

</v-clicks>

::right::

## Solutions

<v-clicks>

- **Efficient Algorithms** - Memory optimized
- **Hardware Utilization** - GPU acceleration
- **Smart Caching** - Texture and vertex caching
- **Vsync Integration** - Stable frame rates

</v-clicks>

---
layout: center
class: text-center
title: Future Outlook
---

# Future Outlook

## Future of AgonLight Graphics Pipeline

<div class="grid grid-cols-2 gap-4 pt-8">

<div>

## Planned

- Extended shading models
- More texture effects
- Performance improvements
- More demo content

</div>

<div>

## Possible

- Multiplayer support
- Network functionality
- Extended I/O devices
- Community content

</div>

</div>

---
layout: center
class: text-center
title: Thank You!
---

# Thank You!

## Questions?

<div class="pt-12">
  <span class="text-6xl opacity-50">
    💻
  </span>
</div>

<div class="pt-8 text-sm opacity-75">
  AgonLight Graphics Pipeline Development<br/>
  2026<br/>
  <span class="text-xs">Retro-computing meets modern graphics development</span>
</div>
