# Moda Mundi (working title)

> A 2D browser fashion game about creative freedom: building women's looks that mix the cultures of different regions of the world.

[🇧🇷 Português](README.md) · 🇺🇸 English

![Game cover](docs/img/capa.png) <!-- [TO FILL] -->

## About

**Moda Mundi** is an indie dress-up game made to be light, quick and visual, mainly on smartphones. Players build looks by mixing pieces from six collections inspired by cultures from different regions, and experiment with **color, texture and shape**.

The project is also a **portfolio** for game development and fashion design students.

**Audience:** people interested in fashion, girls aged 8 to 15, and casual players looking for light, quick entertainment on their phones.

### Principles

- No scores, rankings or ratings of looks. Orders have an objective checklist: done or not done.
- Creative freedom comes first.
- Cultural diversity with context and respect.
- Stars (gold and blue) are only the icon showing that an order is available in that region. They are not a rating.

## Status

🚧 **In preparation.** Development is planned from 12/20/2026 to the first week of February 2027 (6 weeks).

## Play

| Where | Link |
|---|---|
| Browser (Vercel or Cloudflare) | [TO FILL] |
| itch.io | [TO FILL] |
| Android | [TO FILL] (if possible) |
| iOS | [TO FILL] (if possible) |

## How the game works

```mermaid
flowchart TD
  A[Title screen] --> B[Menu]
  B --> C[Play]
  B --> G[Gallery]
  B --> O[Options]
  B --> S[About and credits]
  C --> L[Free mode]
  C --> P[Orders mode]
  L --> M[Build character] --> AT[Studio] --> F[Photo] --> CRL[Optional magazine cover]
  P --> D[Client dialogue] --> AT2[Studio] --> E[Deliver look] --> FA[Earn fame] --> CR[Optional magazine cover]
  FA --> LJ[Shop]
```

### Free mode
No goals. Players build their character (color, eyes, mouth, ears and more), dress the look in the studio, take a photo and, if they want, build a magazine cover.

### Orders mode
A client asks for a look in a short dialogue. Players build the look in the studio, deliver it and earn **fame**.

- **6 main orders** (gold star), one per region.
- **Side orders** (blue star), unlocked after the main ones.
- **Checklist:** collection(s), piece type (pants or skirt, shirt or dress), color and texture.
- The fun is in mixing pieces from different cultures, colors and patterns.

### Fame and shop
**Fame** is the in-game currency. Players spend it in the shop on new pieces, accessories and, possibly, face shapes and skin tones.

### Studio
Look building with **Color, Texture and Shape (CTF)**. Each piece's cultural context is shown in the game, possibly inside the studio.

### Photo and gallery
Look capture, PNG download and a gallery of saved looks.

## Collections

6 collections, each with 6 to 8 pieces (36 to 48 in total). Each collection is a button with the region's name or icon.

1. North America
2. Latin America
3. North Africa
4. Southern Africa
5. Asia
6. Oceania

## Features

**Version 1**
- Free mode and orders mode
- Character creation (free mode)
- Look building by color, texture and shape
- 6 collections, with cultural context
- Orders with checklist, fame and shop
- Photo with PNG download, gallery and optional magazine cover (in both modes)
- Local saving, no login
- Portuguese and English
- Web, and Android/iOS if possible

**If time allows**
- Editable magazine cover: text, colors, filters and stickers
- Reactions when dressing a piece (💓 👍 😝 😄)
- Sound and visual effects

**Out of scope**
- Telemetry
- Sign-up and login
- Scores, rankings and ratings

## Platforms

| Platform | Status |
|---|---|
| Web (HTML5) | Main |
| Android | If possible |
| iOS | If possible (requires a Mac and Xcode) |

Tested browsers and devices: [TO FILL].

## Tech

- **Engine:** Godot 4.8
- **Export:** Web (HTML5), Android and iOS (if possible)
- **Hosting:** Vercel or Cloudflare, and itch.io
- **Renderer:** Compatibility (required for Web) `[TO CONFIRM]`
- **Saving:** JSON in `user://` (IndexedDB in the browser)
- **Color and texture:** shader over grayscale pieces `[TO CONFIRM]`
- **Piece data:** `ItemData` (Godot Resource) `[TO CONFIRM]`
- **Dependencies and plugins:** [TO FILL]

### How to run

1. Install **Godot 4.8**.
2. Clone the repository.
3. Open `project.godot` in Godot.
4. To play: press F5.
5. To export for Web: `Project > Export > Web`. Test by serving the exported folder over HTTP, not by opening the `.html` directly.

### Repository structure `[PROPOSAL]`

```
/
├── project.godot
├── README.md
├── README.en.md
├── AGENTS.md
├── docs/            developer documentation
├── src/             scenes and scripts
├── data/            ItemData, orders and texts
├── assets/
│   ├── pieces/      <region>/<type>/ (top, bottom, ...)
│   ├── character/   body, hair, eyes, mouth, ear, nose
│   └── ui/
└── export/          builds (not in Git)
```

## Art

Hand drawn and digitized.

1. A base mannequin with guide lines is printed on A4 sheets.
2. Sabs and Hynak4 draw the pieces on top of it.
3. The sheets are scanned (1654×2339 px) and cropped to 90%, without resizing the art.
4. Pieces are digitally processed, compressed to transparent WebP and enter the game **in grayscale**, so the shader can apply color and texture.

**Canvas:** 1488×2104 px. It is the scanned sheet (1654×2339 px) cropped to 90%, without resizing the art.

**Layer order (back to front):**

1. Hair (back)
2. Body
3. Ear
4. Hair (front)
5. Mouth
6. Nose
7. Eyes
8. Shoes
9. Bottom
10. Top
11. Full look (replaces the previous ones)
12. Accessories

**Tools:** Krita, paint.net, scanner, Canva and physical drawing supplies.

Visual style and palette: [TO FILL]

## Saving and privacy

- Progress is saved on the device itself, as JSON. Nothing is sent to servers.
- The game **collects no data** and has no login.
- Clearing site data, using a private tab or switching devices can erase progress.
- Backup by file export (download on phones) or save code: [TO CONFIRM]

## Points of attention

- WebP shrinks file size, but in video memory each 1488×2104 layer still takes about 12.5 MB. So the game only loads a piece when it is selected.
- iOS requires a Mac, Xcode and a developer account.
- Known issues: [TO FILL during development]

## Development process

This project documents the journey, not just the result.

| Week | Period | Focus | Log |
|---|---|---|---|
| 1 | 12/20 to 12/26 | Planning and pre-production | [TO FILL] |
| 2 | 12/27 to 01/02 | Technical structure and prototype | [TO FILL] |
| 3 | 01/03 to 01/09 | Look building | [TO FILL] |
| 4 | 01/10 to 01/16 | Orders, collections and CTF | [TO FILL] |
| 5 | 01/17 to 01/23 | Fame, shop, photo and saving | [TO FILL] |
| 6 | 01/24 to 01/30 | Testing, fixes and delivery | [TO FILL] |

Sketches, croquis, moodboards and devlog live in [`docs/processo/`](docs/processo/README.md).

## Roadmap `[PROPOSAL]`

- **v1:** the scope in the Features section.
- **v1.5:** editable magazine cover, reactions and sound/visual effects.
- **v2:** [TO DEFINE] (e.g. new face shapes and skin tones, more orders and collections)

## Team

| Person | Role | Links |
|---|---|---|
| GGM | Programming, architecture, interface and management | [TO FILL] |
| Sabs | Art direction, clothing and collections | [TO FILL] |
| Hynak4 | Characters, poses, eyes, mouths and expressions | [TO FILL] |
| Gabs | Programming support and interfaces | [TO FILL] |

Independent project, made on the team's own initiative.

## Feedback and contributions

Suggestions and bug reports are welcome from friends and game development communities. Channel: [TO FILL].

## License

- Code: [TO DEFINE]
- Art: [TO DEFINE]

## Credits and references

- Cultural references and research sources: [TO FILL]
- Fonts, sounds and music: [TO FILL]

## Documentation

Developer documentation in [`docs/`](docs/README.md) (Portuguese).
