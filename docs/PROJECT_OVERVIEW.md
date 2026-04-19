# AgonLight Presentation - Project Overview

## Project Description
A Slidev presentation about the AgonLight platform — a modern 8-bit computer for retro-computing enthusiasts. Built for Retro Computer Dresden e.V. (2026).

## Technology Stack
- **Presentation Framework:** [Slidev](https://slidev.com/) (Vue-based slide presentations)
- **Styling:** CSS with Press Start 2P retro font
- **Build Tool:** PowerShell script (`build-slides.ps1`) to concatenate individual slide files

## Color Palette (RCD Branding)
```css
--rcd-accent: #E74E52       /* Red - Primary accent */
--rcd-secondary: #30B2A1    /* Teal - Secondary accent */
--rcd-primary: #ED9055      /* Orange - Primary brand color */
--rcd-background: #181818   /* Dark background */
--rcd-text: #eee            /* Light text */
```

## Project Structure
```
├── slides.md              # Generated German presentation (built from slides/)
├── slides-en.md           # English presentation (standalone)
├── slides/                # Individual German slide files (source of truth)
│   ├── 01-deckblatt.md
│   ├── 02-was-ist-agonlight.md
│   ├── 03-ueber-agonlight.md
│   ├── 04-architektur.md
│   ├── 05-grafik-pipeline.md
│   ├── 06-demos.md
│   ├── 07-technische-details.md
│   ├── 08-performance.md
│   ├── 09-entwicklererfahrung.md
│   ├── 10-ausblick.md
│   └── 11-danke.md
├── public/                # Static assets served by Slidev
│   ├── agon-light-top.webp
│   ├── Final_7_quer_dunkel.png
│   ├── Final_7_quer_hell.png
│   └── rcd-logo.png
├── images/                # Source images and logos
├── global.css             # Global Slidev styles (fonts, colors, headings)
├── style.css              # Additional Slidev overrides
├── build-slides.ps1       # Build script: concatenates slides/ → slides.md
├── watch-slides.ps1       # File watcher: auto-rebuilds on changes
└── docs/                  # Documentation
```

## Development Workflow
1. **Edit slides:** Modify individual `.md` files in `slides/` directory
2. **Build:** Run `npm run build:slides` (or `build-slides.ps1`) to generate `slides.md`
3. **Preview:** Run `npm run dev:de` for German or `npm run dev:en` for English
4. **Watch mode:** Run `npm run dev:watch` for auto-rebuild + live preview

## Key Commands
| Command | Description |
|---------|-------------|
| `npm run dev:de` | Build + start German presentation |
| `npm run dev:en` | Start English presentation |
| `npm run dev:watch` | Watch mode with auto-rebuild |
| `npm run build:de` | Build German presentation for export |
| `npm run build:en` | Build English presentation for export |
| `npm run export:de` | Export German presentation as PDF |
| `npm run export:en` | Export English presentation as PDF |

## AgonLight Platform Facts
- **CPU:** eZ80 (Z80-compatible, up to 50 MHz)
- **Coprocessor:** ESP32 (graphics, I/O, WiFi)
- **Memory:** Up to 512KB RAM
- **Graphics:** Custom 3D pipeline with hardware acceleration

## Related Resources
- See `docs/STYLE_GUIDE.md` for the RCD design system
- See `docs/WRITING_GUIDE.md` for content guidelines
