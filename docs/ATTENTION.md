# Attention: a first step toward a "virtual massage"

Status: first prototype (2026-12-07), in the viewer's blur panel ("Attention", off by default).

## The aim

Light that someone watching maps onto their own trunk, so they feel its expansion and
contraction in themselves, and then light that moves around, like a massage. The user named three
things that matter, in order:

1. **The display maps to one's own body,** covering at least the ribs and the abdomen.
2. **A spotlighted place (the attention) with depth:** inside the trunk, not a mark on the skin.
3. **Expansiveness at that place.** Maybe. A parameter change such as "lower viscosity" would be
   nearly invisible. This is deferred.

The first case: the symmetric seated reference breath. The attention starts at the bottom of the
sternum and glides slowly and continuously upward.

## What is the model and what is made up

| | Source |
|---|---|
| The breath's light pattern (outward motion of the trunk surface, blurred along it) | **model** (A2, the seated reference breath) |
| Each surface point's 3D rest position, used for distances to the attention point | **model geometry** (`y` added to the surface data) |
| The attention point, its path (xiphoid → 1 cm below the top of the ribcage), its pace and depth | **made up** |
| The lamp falloff 1/(d² + 1.5²) and the "elsewhere" floor | **made up** |
| The inner disc ("moon"): its size, brightness, the cloud's extinction and halo, the reddening | **made up** |
| The drawn head, neck, shoulders, arms and hips; the mirror view; the sway | **made up** (not modelled, no light) |

## How it works

- **Mapping to oneself.** Body outline, life-size (13 px per cm on the canvas; use "Show in its own
  window" and full screen), a dim drawn figure around the trunk. The view is a **mirror**: your left
  is on the screen's left. The earlier blur drew a person facing you, which is the opposite.
- **The lamp.** The attention is a point on the midline, a share of the trunk's depth behind the
  front wall ("depth", default a third). Each surface point's light is multiplied by
  floor + (1 − floor)·L, where L = (ε² + d_min²)/(ε² + d²), ε = 1.5 cm. L is 1 at the nearest point. So
  a shallow point lights a tight patch, and a deeper one lights a wider, softer area. Because it is a
  1/d² falloff and not a Gaussian, depth changes the width: with a Gaussian in 3D distance, the
  normalised lateral profile would not depend on depth at all.
- **Depth: a moon seen through a cloud** (the user's ideas, 2026-12-07). The breath light is additive,
  and added light cannot say what is in front of what. So the attended place is a disc in its own layer
  behind the breath light, and the breath light is a cloud in front of it. This is the standard model
  of a light source seen through a thin scattering layer:
  - **Extinction (Beer–Lambert):** the disc is dimmed by exp(−τ_c). The optical depth is
    τ_c = (cloud × the cell's breath brightness + 0.05 × depth in cm) × EXT_c, with
    EXT = (0.75, 0.92, 1.15) for red, green and blue. Blue is taken out more, so a deeper point or a
    fuller breath reddens the disc.
  - **Forward scattering:** the light taken out comes back as a halo round the disc: × (1 − exp(−τ)) ×
    "halo", as a Gaussian of σ = 2 × the disc's σ + 0.2 × depth (cm). That is the disc blurred wide,
    evaluated directly.
  - **The result:** a thin cloud gives a crisp disc and a faint halo; a thick one gives a dim disc in a
    larger glow. A first version (veil: a linear opacity, no halo) only hid the disc. A real moon
    lights the whole cloud, which swamped the breath, so at the user's request the defaults are toned
    down: halo 1.5, its width as above (first 3σ + 0.4 × depth), and the disc's brightness capped at 0.9.
  - **The disc** (at the user's request): a small disc, σ = 0.15 × (1.5 + 0.9 × depth) cm (first a quarter of the lamp-era width, then 60% of that diameter), whose profile is
    min(1, 1.6·Gaussian), so its centre caps out flat to about σ. Its brightness scales with the breath
    light around it: (|motion| / reference peak)^γ, averaged with weights L⁴ over the front surface,
    × 2.2 × "inner glow", capped at 0.9 × min(1, inner glow / 0.5). The displayed brightness is
    cap × (0.6 + 0.4 × that / cap), so it dims by at most 40% at the end of breathing out and never goes out
    (at the user's request; it first went 0.02 → 0.79 → 0.01). The cloud thickens as the breath fills,
    so the two partly cancel. That is kept
    on purpose, to see how it reads.
  - The extinction per cm of depth, EXT and the halo shape are made up and set by eye. Nothing is fitted.
- **Glide.** Continuous, N breaths from the xiphoid to the top of the sternum ("glide", default 12),
  then a one-breath fade at the top, and it starts again. It is driven by the playback clock, so
  pause and speed apply. "Where I click" holds it at a clicked point instead.
- **Sway** (off by default): a ±4° turn about the vertical axis, period 3 breaths, so the inner
  point shifts against the surface.

## A model fact that shapes the design

At the reference breath's peak (4 cm blur, |motion| × projected area), the seated back moves about
7% as much as the front (22 vs 324). Supine is about 12%; prone is about 50%. A back view, the
natural one for massage, is therefore nearly dark in the model unless the posture is prone.

## How to judge it

One person's self-report, so it is no evidence beyond that person. Sessions of about 3 minutes, full
screen, seated, at the viewer's 1× pace.

- **Ownership** (0–10, "this is my torso"): mirror on versus off; the figure on versus off.
- **Localisation:** while the attention rests in or glides through a place, is that place felt more
  than with Attention off?
- **Depth:** does the inner object read as inside? Compare cloud 0 (no in front or behind) with the
  default, and shallow with deep.
- **Entrainment:** does the watcher's breath follow the figure's, or fight it?
- **Control:** put the attention ("where I click") where the model barely moves. If it is felt
  anyway, that is suggestion, not the model.

Log the ratings in the private log.

## Next, if the first two aspects work

- **Expansiveness:** a breathing lens (the display magnifies slightly around the attention while
  breathing in), or a radiating spread from the point on each in-breath. A "felt" case that gives the
  attended region a bigger share of the same tidal volume is more model-like but probably subtle.
- **Paths:** stations held for N breaths; other paths (lower ribs, left/right, belly); paths onto the
  drawn limbs (made up).
- **Control:** the breath following the watcher (hold Space while breathing in), then a sensor.
- **Back view** for prone.
