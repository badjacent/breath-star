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
| The inner object: its glow, its colour by depth, and the veil (opacity of the breath light over it) | **made up** |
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
- **Depth through occlusion and colour** (the user's suggestion, 2026-12-07). The breath light is
  additive, and added light cannot say what is in front of what. So the attended place is drawn as
  an object in its own layer beneath the breath light. The breath light is a partly opaque veil:
  each cell's brightness × "veil" is its opacity. The object shows through where the breath is quiet
  and is covered where the breath is bright, so it is veiled at full breath and clearest at the end
  of breathing out. Its colour goes from warm white just behind the wall to amber, then red, deeper
  in, as light seen through tissue does.
- **The inner object** (revised 2026-12-07, at the user's request): a small disc, σ = (1.5 + 0.9 × depth)/4 cm,
  a quarter of the first version's width. Its profile is min(1, 1.6·Gaussian), so the centre caps out flat
  out to about σ. Its brightness scales with the breath light around it: the breath light's
  brightness, (|motion| / reference peak)^γ, averaged with weights L⁴ (the lamp falloff, sharpened) over the
  front surface, × 2 × "inner glow", capped at 0.95. So it swells with each in-breath and nearly vanishes at
  the end of breathing out. In the seated reference, with the point about 7 cm above the xiphoid, its peak goes
  0.02 → 0.79 → 0.01 over the breath.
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
- **Depth:** does the inner object read as inside? Compare veil 0 (no in front or behind) with the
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
