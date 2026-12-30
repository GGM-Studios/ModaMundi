# Moda Mundi (working title)

> A 2D fashion game for browsers, centered on creative freedom in putting together women’s outfits that bring together cultures from different regions of the world.

🇺🇸 English · [🇧🇷 Portuguese](README.md)

[If you’re working on the project, click here](docs/README.md)

<!-- ![Capa do jogo](docs/img/capa.png) <!-- [A PREENCHER] -->

## About

**Moda Mundi** is an indie *dress-up* fashion game designed to be light, quick, and visual, especially on mobile. Players put together outfits by mixing pieces from seven collections inspired by cultures from different regions, and experiment with **color and texture** in a calm, handcrafted visual style.

The project also serves as a **portfolio** for game development and fashion design students.

**Audience:** People interested in fashion, girls ages 8 to 15, and casual players looking for quick, light entertainment on their smartphones.

### Principles

- No scores, rankings, or ratings for outfits. Requests use an objective checklist: either you meet the requirements or you don’t.
- Creative freedom comes first.
- Cultural diversity, presented with context and respect.
- A peaceful atmosphere: soft colors, with no overly bold or vibrant hues.
- Handcrafted aesthetic: putting together an outfit should feel like creating a small work of art.
- The stars (gold and blue) only indicate that there’s a request in that region. They are not ratings.

## Status

🚧 **In development.** Scheduled to run from 12/20/2026 through the first week of February 2027 (6 weeks).
<!--
## Play Now

| Where | Link |
|---|---|
| Browser (Vercel or Cloudflare) | [TO BE FILLED IN] |
| itch.io | [TO BE FILLED IN] |
| Android | [TO BE FILLED IN] (if possible) |
| iOS | [TO BE FILLED IN] (if possible) |
-->

## How the game works

```mermaid
flowchart TD
  A[Main menu] --> B[Menu]
  B --> C[Play]
  B --> G[Gallery]
  B --> O[Options]
  B --> S[About & credits]
  C --> L[Free mode]
  C --> P[Requests mode]
  C --> LJ[Shop]
  L --> M[Create character] --> AT[Atelier] --> F[Photos & Gallery]
  P --> D[Customer's request] --> AT2[Atelier] --> E[Deliver look] --> FA[Obtain fame]
  FA --> LJ
```

### Free Mode
No objectives. The player customizes the character (skin color, eyes, mouth, ears, and more), puts together an outfit in the atelier, takes a photo, and saves it to the gallery.

### Request Mode
A customer asks for an outfit in a quick dialogue. The player puts together the look in the atelier, delivers it, and earns **fame** (with the option to photograph the outfit and visit the shop afterward).

- **6 main requests** (gold star), one for each region.
- **Side requests** (blue star), unlocked after the main ones.
- **Checklist:** varies per request and may combine garment type, color, texture and region of origin.
- The fun is in mixing pieces from different cultures, colors, and patterns.

### Fame and Shop
**Fame** is the game’s currency. Players can use it to buy new clothes, accessories, and possibly skin tones in the shop.

### Atelier
Putting together an outfit with **color and texture**. The cultural context of each item is shown in the game, possibly within the atelier.

- The mannequin is centered on a sheet of textured paper or a canvas.
- Body customization options are on the left (Free Mode only).
- Clothes are on the right (in both modes), in a binder with the buttons Top, Bottom, Complete, Coat, Shoes and Accessory.

### Visual design and navigation
The opening menus are arranged on a single craft worktable, with papers, documents, and art supplies scattered across it. Navigating between them is reminiscent of *The Binding of Isaac: Rebirth*: the camera moves smoothly from section to section (Home, Menu, Play, Gallery, Options, and About/Credits).

When starting an activity (**Free Mode**, **Requests**, or **Shop**), the game transitions to a new scene with its own setting:
- **Atelier (Free Mode and Requests):** keeps the worktable layout but refreshes the setting (mannequin centered, character options on the left, and clothing binder on the right).
- **Request Counter:** At the start of Request Mode, the camera moves away from the worktable to show the customer behind a counter, explaining their request through dialogue. Once the request is accepted, the camera returns to the worktable so the player can put together the outfit.


### Photos and Gallery
Capture the outfit, download it as a PNG, and view a gallery of saved outfits.

## Collections

7 collections, each with 6 to 8 items (42 to 56 total). Each collection is a button labeled with the region's name or icon.

1. North America
2. Latin America
3. North Africa
4. Southern Africa
5. Asia
6. Europe
7. Oceania

## Features

**Version 1**
- Free Mode and Requests modes
- Character customization (Free mode)
- Create outfits by color and texture
- Handcrafted menus on a single table, with a camera and dedicated scenes for the atelier, counter, and shop
- 7 collections with cultural context
- Requests with a checklist, fame, and a shop
- Take photos, download them as PNGs, and view them in a gallery
- Local saving, no login required
- Portuguese and English
- Web, and Android/iOS if possible

**If there's time**
- **Magazine cover (optional):** an extra feature for decorating the final photo with text, colors, filters, and stickers. It isn't required to complete the outfit—the player can take a photo and save it directly to the gallery without creating a cover.
- Reactions to putting on an item (💓 👍 😝 😄)
- Sound and visual effects


**Out of scope**
- Telemetry
- Shape variations for clothing pieces
- Sign-up and login
- Scores, rankings, and ratings

## Platforms

| Platform | Status |
|---|---|
| Web (HTML5) | Primary |
| Android | If possible |
| iOS | If possible (requires a Mac and Xcode) |

Tested browsers and devices: [TO BE FILLED IN].

## Technology

- **Engine:** Godot 4.8
- **Export:** Web (HTML5), Android, and iOS (if possible)
- **Hosting:** Vercel or Cloudflare, and itch.io
- **Renderer:** Compatibility (required for Web)
- **Navigation:** desk scene (`Mesa`) with `Camera2D` for the initial menus, transitioning to dedicated gameplay scenes (Atelier/Counter and Shop).
- **Saving:** JSON in `user://` (IndexedDB in the browser)
- **Color and texture:** shader applied to grayscale items
- **Item data:** `DadosPeca` (Godot Resource)
- **Dependencies and plugins:** [TO BE FILLED IN]

### How to run

1. Install **Godot 4.8**.
2. Clone the repository.
3. Open `project.godot` in Godot.
4. To play: press F5.
5. To export for Web: `Project > Export > Web`. Test by serving the exported folder over HTTP; don't open the `.html` directly.

### Repository structure

```
/
├── project.godot
├── export_presets.cfg
├── README.md · README.en.md · AGENTS.md
├── docs/               developer documentation
├── src/
│   ├── principal.tscn  main scene and screen switching
│   ├── mesa/           menus (single desk and sections)
│   ├── telas/          free mode, requests and shop
│   ├── data/           data classes and request checking
│   └── teste/          data test scene
├── data/
│   ├── pecas/          <regiao>/<tipo>/*.tres
│   ├── conjuntos/      Complete button
│   ├── pedidos/        DadosPedido (.tres)
│   ├── texturas/       DadosTextura (.tres)
│   └── traducoes/      mesa.csv, jogo.csv
├── assets/
│   ├── pecas/          <regiao>/<tipo>/*.webp
│   ├── personagem/     boca, cabeca, corpo, cabelo_frente, cabelo_tras, nariz, olho, orelha
│   └── interface/      interface art
└── export/             builds (ignored by Git)
```

## Artwork

Handmade and digitized.

1. A base mannequin with guide lines is printed on A4 sheets.
2. Sabs and Hynak4 draw the pieces over the template
3. The sheets are scanned (1654×2339 px) and cropped to 90%, without resizing the artwork.
4. The pieces are digitally processed, compressed as transparent WebP files, and added to the game **in grayscale** so the shader can apply color and texture.

**Canvas:** 1488×2104 px. This is the scanned sheet (1654×2339 px), cropped to 90% without resizing the artwork.

**Layer order (back to front):**

1. Hair (back)
2. Body
3. Head (face shape)
4. Ear
5. Mouth
6. Nose
7. Eyes
8. Hair (front)
9. Shoes
10. Bottom
11. Top
12. Coat
13. Accessories

The order is defined by the `Camada` enum in `src/data/dados_peca.gd`.

**Tools:** Krita, paint.net, scanner, Canva, and traditional drawing materials.

Visual style: handmade, relaxed feel, soft colors. Palette: beige tones (`#F2E8D5`, `#D5C2A5`), browns (`#7D5333`, `#463020`, `#382E28`), olive green (`#6F7D5C`), and terracotta red (`#B8523B`, `#C97A63`).

## Saving and privacy

- Progress is saved locally on your device as JSON. Nothing is sent to any servers.
- The game **does not collect data** and has no login.
- Clearing site data, using a private browsing tab, or switching devices may erase your progress.
- Back up by exporting a file (download on mobile) or using a save code: [TO BE CONFIRMED]

## Things to keep in mind

- WebP reduces file sizes, but in video memory each 1488×2104 layer still takes up about 12.5 MB. That's why the game only loads a piece when you select it.
- iOS requires a Mac, Xcode, and a developer account.
- Known issues: [TO BE FILLED IN during development]

## Development process

This project documents the journey, not just the end result.

| Week | Period | Focus | Log |
|---|---|---|---|
| 1 | 12/20 to 12/26 | Planning and preproduction | OK |
| 2 | 12/27 to 01/02 | Technical setup and prototype | In progress |
| 3 | 01/03 to 01/09 | Outfit Styling | [TO BE FILLED IN] |
| 4 | Jan 10–16 | Requests, Collections, and CT (Color & Texture) | [TO BE FILLED IN] |
| 5 | Jan 17–23 | Fame, shop, photos, and saving | [TO BE FILLED IN] |
| 6 | Jan 24–30 | Testing, Fixes, and Release | [TO BE FILLED IN] |

Drafts, sketches, mood boards, and devlogs are in [`docs/processo/`](docs/processo/README.md).

## Roadmap

- **v1:** the scope outlined in the Features section.
- **v1.5:** an editable magazine cover, reactions, and audio and visual effects.
- **v2:** `[TO BE DETERMINED]` (e.g., new skin tones, more requests and collections)

## Team

| Person | Role | Links |
|---|---|---|
| GGM | Programming, architecture, interface design, and project management | [TO BE FILLED IN] |
| Sabs | Art direction, clothing, and collections | [TO BE FILLED IN] |
| Hynak4 | Characters, poses, eyes, mouths, and expressions | [TO BE FILLED IN] |
| Gabs | Programming and interface support | [TO BE FILLED IN] |

An independent, self-funded project.

## Feedback and Contributions

Suggestions and bug reports are welcome from friends and game development communities. Channel: [TO BE FILLED IN].

## License

- Code: [TO BE DETERMINED]
- Art: [TO BE DETERMINED]

## Credits and References

- Cultural references and research sources: [TO BE FILLED IN]
- Fonts, sounds, and music: [TO BE FILLED IN]

## Documentation

Developer documentation is available at [`docs/`](docs/README.md).
