# Acorn Season — Game Design

## Concept

A small flying squirrel gathers acorns to stock its burrow before winter arrives. A short, complete
3D platformer — 5 levels — built in Godot 4, with a text/code-first workflow (scenes, materials,
shaders, and level logic written as plain-text files wherever possible, rather than built primarily
through the editor GUI).

## Core movement

- Run, jump, **double jump**, and **glide** (hold a button mid-air to spread and float across gaps/
  canyons, descending slowly).
- Glide is the signature mechanic — levels are built around canyons, gusts, and height to make it
  feel good.
- Standard 3rd-person follow camera. Keyboard+mouse is the primary input; gamepad support is added
  early since Godot's input system makes it cheap to support both from the start.

## Progression & levels (5 total, following the seasons)

1. **Early Autumn** — tutorial-ish, gentle forest, introduces running/jumping/gliding.
2. **Peak Autumn** — bigger gaps, wind gusts, first grumpy wildlife (e.g. a territorial owl that
   swoops to shoo you off branches).
3. **Rainy Day** — slippery wet logs/rocks, rising water hazards, a cranky rabbit guarding its
   burrow.
4. **First Frost** — icy platforms (reduced traction), crumbling frost-covered branches, buzzing
   bees disturbed from a hive.
5. **First Snowfall** — finale level, combines hazards from earlier levels, ends at the squirrel's
   burrow.

Each level has a **target acorn count** required to unlock the path to the next level. This
encourages exploring each level rather than beelining to the exit, but 100% collection is never a
hard requirement to finish the game.

## Hazards & enemies

- A mix of **grumpy wildlife** (owl, rabbit, bees — non-violent; they shoo or bump the player, no
  combat) and **environmental hazards** (ice, wind, crumbling branches, water).
- Getting hit: the player **drops some currently-carried acorns** and respawns at the last
  checkpoint. A real cost, but never a hard fail state or full level restart.

## Ending

Reaching the end of level 5 deposits the player's acorns in the burrow; a short closing scene shows
the burrow stocked full as snow falls. Win condition, roll credits.

## Art & tech approach

- **Godot 4**, GDScript, low-poly stylized look — not photorealistic. Leans on color, lighting, and
  simple shapes rather than detailed modeling.
- Characters/props sourced from free/CC0 asset packs (Kenney, Quaternius, etc.) where a hand-made
  asset is needed. Procedural/scripted elements — terrain shaping, particle effects (falling leaves,
  snow), lighting/weather per level — are built in code so most of the work can happen as text files
  rather than editor GUI sessions.
- The editor GUI is still needed occasionally: dropping in downloaded asset packs, glancing at
  results, and fine visual tuning. Scene composition, movement code, hazard logic, and level
  scripting are done as code.

## Out of scope

- No combat/attacking.
- No multiplayer.
- No save-file complexity beyond basic level-unlock state.
- No voice acting.

The goal is tight movement, 5 levels, and a satisfying ending — not a bigger scope than that.
