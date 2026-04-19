# Style Guide - Retro Computer Dresden

This document outlines the design system, colors, typography, and component styles used throughout the Retro Computer Dresden website.

## 🎨 Color Palette

### Primary Colors
```css
--accent-color: #E74E52        /* Red - Primary accent */
--secondary-color: #30B2A1     /* Teal - Secondary accent */
--primary-color: #ED9055       /* Orange - Primary brand color */
```

### Background Colors
```css
--background-color: #181818    /* Dark background */
--accent-background-color: #111     /* Very dark accent background */
```

### Text Colors
```css
--text-color: #eee            /* Light text */
```

### Additional Colors
- **White**: `#ffffff` - Dividers, borders
- **Light Gray**: `#ccc` - Secondary text, captions
- **Medium Gray**: `#999` - Muted text
- **Dark Gray**: `#666` - Disabled states
- **Code Background**: `#2d2d2d` - Code blocks
- **Form Border**: `#595959` - Input borders
- **Success Green**: `#8dff80` - Dialog backgrounds

### Pixelforscher Landing Palette
The Pixelforscher area uses a dedicated neon-meets-midnight palette to distinguish the program from the general club branding
while staying in a retro-futuristic mood.

```css
--pixelforscher-ink: #050b1a;          /* Deep backdrop for hero gradients */
--pixelforscher-panel: #0f1b32;        /* Section background */
--pixelforscher-card: #16254a;         /* Cards and info modules */
--pixelforscher-glow: #5de0ff;         /* Primary accent/callouts */
--pixelforscher-highlight: #7c5dff;    /* Secondary accent for borders/shadows */
--pixelforscher-border: rgba(93, 224, 255, 0.3); /* Soft luminous borders */
--pixelforscher-muted: rgba(255, 255, 255, 0.7);  /* Text tone for descriptions */
```

Usage guidelines:
- Hero + form sections combine gradients of `--pixelforscher-ink` and `--pixelforscher-panel` with glow borders.
- Cards and info boxes use `--pixelforscher-card` plus highlights from `--pixelforscher-highlight`.
- Text helpers and helper copy adopt `--pixelforscher-muted` for better hierarchy on dark surfaces.

## 🔤 Typography

### Font Families

#### Primary Font: Inter UI
- **Usage**: Body text, general content
- **Weight**: 100-900 (variable font)
- **Style**: Oblique 0deg-10deg
- **File**: `/fonts/Inter-3.19.var.woff2`

#### Accent Font: Press Start 2P
- **Usage**: Headings, buttons, navigation, retro elements
- **Weight**: Normal
- **Style**: Monospace, pixelated
- **File**: `/fonts/PressStart2P-Regular.woff2`

### Typography Scale

#### Headings
```css
h1 {
  font-size: 2em;
  font-family: var(--font-family-accent);
  margin: 0.67em 0;
}

h2 {
  font-size: 1.5em;
  font-family: var(--font-family-accent);
  margin: 0.5em 0;
}
```

#### Body Text
```css
body, p, ul, ol {
  font-size: 1rem;
  line-height: 1.6;
  font-family: var(--font-family);
}
```

#### Large Screen Typography (1200px+)
```css
h1 { font-family: var(--font-family-accent); }
h2 { 
  line-height: 4rem;
  font-family: var(--font-family-accent);
}
body, p, ul, ol {
  font-size: 1.2rem;
  line-height: 1.6;
}
```

## 🎯 Component Styles

### Buttons

#### Primary Button (.btn)
```css
.btn {
  border-radius: 0;                    /* No rounded corners */
  border: 2px solid var(--accent-color);
  background: var(--primary-color);
  color: #181818;
  box-shadow: 3px 3px 0 var(--accent-color);
  padding: .5rem .9rem;
  font-family: "Press Start 2P", monospace;
  font-size: .7rem;
  letter-spacing: 1px;
  text-transform: uppercase;
}

.btn:hover {
  background: var(--secondary-color);
  color: #000;
}
```

#### Event Hero Buttons
```css
.event-hero__cta, .event-hero__ghost {
  border-radius: 0;
  border: 2px solid var(--accent-color);
  background: var(--accent-background-color);
  color: var(--text-color);
  font-family: 'Press Start 2P', monospace;
  text-transform: uppercase;
  padding: 0.6rem 1rem;
  box-shadow: 3px 3px 0 var(--primary-color);
}

.event-hero__cta:hover, .event-hero__ghost:hover {
  background: var(--secondary-color);
  color: #000;
  box-shadow: 3px 3px 0 var(--accent-color);
}
```

### Cards & Containers

#### Event Hero Card
```css
.event-hero {
  border-radius: 0;
  border: 2px solid var(--primary-color);
  box-shadow: 4px 4px 0 var(--accent-color);
  margin: 16px 0;
  color: #fff;
  overflow: hidden;
}
```

#### Subscription Box
```css
.subscription-box {
  background: var(--accent-background-color);
  border: 2px solid var(--primary-color);
  box-shadow: 4px 4px 0 var(--accent-color);
  transition: transform .12s ease-out, box-shadow .12s ease-out;
}

.subscription-box:hover {
  transform: translate(-2px, -2px);
  box-shadow: 6px 6px 0 var(--accent-color);
}
```

### Navigation

#### Header Navigation
```css
header nav {
  background: hsla(0,0%,100%,0.9);
  height: var(--nav-h);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 0 1.5em;
  z-index: 1000;
}
```

#### Mobile Menu
```css
#hamitems a {
  font-family: var(--font-family-accent);
  font-size: 1.2rem;
  color: var(--text-color);
  text-align: center;
  padding: 0.5rem;
}
```

## 🎨 Visual Effects

### Retro Scanline Effect
```css
header::before {
  background: repeating-linear-gradient(
    0deg,
    rgba(255,255,255,0.05) 0px,
    rgba(255,255,255,0.05) 1px,
    transparent 2px,
    transparent 4px
  );
  opacity: 0.2;
}
```

### Pixelated Elements
```css
ul li::before {
  background: var(--primary-color);
  image-rendering: pixelated;
  box-shadow: 2px 2px 0 var(--accent-color);
}
```

### Box Shadows
- **Standard**: `3px 3px 0 var(--accent-color)`
- **Hover**: `6px 6px 0 var(--accent-color)`
- **Event Hero**: `4px 4px 0 var(--accent-color)`

## 📱 Responsive Design

### Breakpoints
- **Mobile**: `max-width: 700px`
- **Tablet**: `max-width: 768px`
- **Desktop**: `min-width: 1200px`

### Container Widths
```css
section {
  width: 100%;
}

@media (min-width: 768px) {
  section { width: 100%; }
}

@media (min-width: 1200px) {
  section { width: 100%; }
}
```

## 🎯 Design Principles

### Retro/Arcade Aesthetic
- **No rounded corners** - All elements use sharp, pixelated edges
- **Pixelated shadows** - Box shadows create depth without blur
- **Monospace fonts** - Press Start 2P for headings and UI elements
- **Bold colors** - High contrast, vibrant color palette
- **Grid-based layouts** - Clean, structured design

### Accessibility
- **High contrast** - Dark background with light text
- **Clear typography** - Readable font sizes and line heights
- **Focus states** - Visible focus indicators for keyboard navigation
- **Semantic HTML** - Proper heading hierarchy and structure

### Performance
- **Variable fonts** - Inter UI with weight range 100-900
- **Optimized images** - WebP format with fallbacks
- **Minimal CSS** - Purged unused styles
- **Efficient layouts** - CSS Grid and Flexbox

## 🛠️ CSS Custom Properties

### Available Variables (Data Hub Gateway)

Das Gateway nutzt ein Zwei-Theme-System (`basic` und `retro`), definiert in `_variables.scss`:

```css
/* Basic Theme (Default-Fallback) */
:root, [data-theme="basic"] {
  --bg-primary: #1a1a2e;
  --bg-secondary: #16213e;
  --border-color: #0f3460;
  --accent: #e94560;
  --accent-hover: #c73650;
  --text-primary: #e0e0e0;
  --text-muted: #888;
  --text-dim: #555;
  --success: #4ade80;
  --warning: #fbbf24;
  --link-color: #63b3ed;
  --link-hover: #90cdf4;
  --hover-bg: rgba(233, 69, 96, 0.05);
  --accent-bg: rgba(233, 69, 96, 0.12);
  --border-dim: rgba(15, 52, 96, 0.5);
}

/* Retro Theme (aktiver Default) */
[data-theme="retro"] {
  --bg-primary: #181818;
  --bg-secondary: #222;
  --border-color: #444;
  --accent: #ED9055;
  --accent-hover: #d07840;
  --text-primary: #eee;
  --text-muted: #999;
  --text-dim: #666;
  --success: #30B2A1;
  --warning: #e6b830;
  --link-color: #7ec8e3;
  --link-hover: #a8dcf0;
  --hover-bg: rgba(237, 144, 85, 0.08);
  --accent-bg: rgba(237, 144, 85, 0.12);
  --border-dim: rgba(68, 68, 68, 0.5);
}
```

### Website CSS Variables (Hauptseite)

Die Hauptseite (Eleventy/11ty) nutzt ein anderes Naming:

```css
:root {
  --accent-color: #E74E52;
  --secondary-color: #30B2A1;
  --primary-color: #ED9055;
  --background-color: #181818;
  --accent-background-color: #111;
  --text-color: #eee;
  --font-family-accent: 'Press Start 2P', monospace;
  --font-family: Inter UI, sans-serif;
  --nav-h: 56px;
  --main-width: calc(100vw - 3em);
}
```

### Usage Guidelines
- Always use CSS custom properties for colors
- Use `var(--color-name)` instead of hardcoded values
- Maintain consistency across components
- Test color combinations for accessibility

## 📋 Component Checklist

When creating new components, ensure they follow:

- [ ] Use CSS custom properties for colors
- [ ] Apply retro aesthetic (no rounded corners, pixelated shadows)
- [ ] Use appropriate font families (Inter UI for body, Press Start 2P for headings)
- [ ] Include hover states with color transitions
- [ ] Test responsive behavior
- [ ] Maintain consistent spacing and sizing
- [ ] Follow accessibility guidelines
- [ ] Use semantic HTML structure

## 🎨 Color Usage Guidelines

### Accent Color (#E74E52)
- Primary buttons and CTAs
- Links and interactive elements
- Box shadows for depth
- Borders for emphasis

### Secondary Color (#30B2A1)
- Hover states
- Secondary actions
- Accent elements
- Progress indicators

### Primary Color (#ED9055)
- Main brand color
- Headings and titles
- Primary actions
- Highlight elements

### Background Colors
- **Dark (#181818)**: Main background
- **Accent (#111)**: Cards and containers
- **Light (#eee)**: Text on dark backgrounds
