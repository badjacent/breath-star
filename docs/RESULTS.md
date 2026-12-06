# Results

The model's defaults as of 2026-11-11 (costal arch ×5), against each source. Quiet breathing is held at 0.56 L, so
"drive" is what a configuration needs relative to sitting. Shares are upper ribcage / lower ribcage
/ belly, % of the breath. Sources are in `reference/LITERATURE.md`. Every command named here prints
the full table.

## The seated base (`breathstar volume-fit`)

Three fixed-sign muscle groups (diaphragm, upper rib muscles, lower rib muscles) fitted to
Takashima 2017's seated marker motion **and** Mendes 2020's seated compartment volumes (men).

| | upper | lower | belly | markers within SD |
|---|---|---|---|---|
| model | 39.8 | 15.2 | 44.9 | 12/12 |
| Mendes 2020, men seated (OEP, n = 31) | 37.4 ± 8.4 | 21.9 ± 5.8 | 40.8 ± 10.5 | – |

Fitting the markers alone gives 32/12/56 just as well (χ² 1.1 against 1.9 over 12 components): the
markers don't pin the shares, the volumes do. The lower ribcage stays ~1.2 SD low (see STATUS).

## Postures (`breathstar stage3`)

One parameter set; supine and right side down are fitted (contact stiffness, belly-wall gain, the
upper rib muscles' postural share), 45° and face down are held out.

| | model | data |
|---|---|---|
| standing (derived from the hips: lumbar 13.5° more extended than sitting) | 41.1/15.3/43.6; end-expiratory volume as sitting | a little more ribcage than sitting (Verschakelen 1995, Gómez-Recio 2024); FRC as sitting (Attali 2024) |
| 45°, shares | 34.5/13.3/52.2 | Mendes men 31.0/14.3/55.4; LoMauro 2024 belly 52.0 |
| supine, shares | 23.3/9.7/67.0 | Mendes men 19.5/11.5/69.8; Kouyama 2016 14/18/66 |
| side-lying, floor-side lung | 56.3% (59.2% before 2026-12-06) | 51–62% (Amano, Grant) |
| side-lying, floor-side chest wall | moves less (214 vs 346 mL; 224 vs 336 before 2026-12-06; 234 vs 326 before the front wall's halves could shift, 2026-11-26) | less, from the lower ribcage and belly (Nozoe 2014; sizes paywalled) |
| sitting → supine, end-expiratory volume | **−1.02 L: a known miss since 2026-12-06** (−0.84 before) | −0.81 L (Lumb & Nunn) |
| sitting → side, end-expiratory volume | **−0.93 L: a known miss since 2026-12-06** (−0.40 before) | −0.46 L |
| seated → weightless, end-expiratory volume | −1.33 L (−0.42 before 2026-12-06) | about −0.5 L (Elliott 1994, from standing) |
| face down, end-expiratory volume | −0.75 L (+0.25 before 2026-12-06) | below sitting |
| face down, belly | 75.7% | **42.5% (LoMauro 2024): a known miss** |
| supine drive | diaphragm ×1.04, upper rib muscles ×0.62 | parasternals 0.90–0.95 (Wakode), scalenes about halved when inverted, diaphragm unchanged |

**2026-12-06: the pleural field and the flanks.** An independent review found two errors, both fixed:

- **The pleural pressure gradient was measured from the origin** (the iliac crests, at the back)
  rather than from each lung. A lung's pleural pressure is set by its volume, so the offset acted as a
  false uniform pressure that changed with posture. Seated it pulled the lungs in by about 7.8 cmH2O,
  supine 2.5. Face down it pushed them out by 2.5. Each lung's field is now taken from its own volume
  centroid. The term across the mediastinum had the opposite sign; it now moves the mediastinum toward
  the floor, so at rest the floor lung is the smaller (Amano 2024).
- **The flanks carried an inward phasic force** (about −0.4 cmH2O) that held them at the reference's
  zero, even with the other muscles switched off. They now settle where the abdominal pressure and
  their springs balance.

The shares barely move (supine 23.3/9.8/67.0 → 23.3/9.7/67.0; side-lying floor-side lung 59 → 56%).
The resting volumes move a lot, and the matches for sitting → supine, sitting → side and
seated → weightless are lost: they had leaned on the error. What remains is the abdomen's pull on the
domes: on its own it gives −1.10 L from seated to weightless, which is too large or too little
resisted. Face down now rests below sitting instead of above it. The refit of contact stiffness and
wall gain is flat (χ² 11.1 at 50 cmH2O/cm against 9.5 at the grid's edge, 200), so both are kept.

## The spine's shape (`breathstar stage4`)

| | model | data |
|---|---|---|
| slumped / upright ribcage volume | 0.80 | 0.86 (Hazaki & Okada) |
| rotation 30°: lateral motion at the axilla | less (1.81 → 1.49 mm) | less (sitting-posture study, n = 7) |
| extension 15°: lateral motion at the 9th rib | less | **more (same study): a known miss** |
| side-bend 20°: wall | the open side moves more (295 vs 265 mL) | no data |
| side-bend 20°: lungs | the crowded side fills more (284 vs 276 mL) | no data |

## Patients (`breathstar patients`)

One muscle group silenced, sitting and lying. The ribcage moves inward with the rib muscles
paralysed (Mortola 1978) and the front belly with the diaphragm paralysed (Higenbottam 1977); the
lower front moves in while the sides widen with the diaphragm alone, supine (Estenne 1985), since the
costal arch was set to ×5 (`breathstar patients --arch`: the front crosses zero between ×3 and ×4;
the seated patient directions hold to ×6). Whether each paradox is worse lying down depends on
whether the drive or the breath is held. The belly paradox sitting (none upright, Kreitzer 1978) is masked by expiratory abdominals used
upright (~1.5 cmH2O, assumed; `--expiratory`).

## Legs (`breathstar legs`)

Knees bent, feet standing: the belly share rises 1.5 points, and the **low** belly moves ~27% more
(3.96 → 5.02 mm) while the high belly doesn't. The lumbar-flexion rule (0.15 × hip flexion) sits
inside supine MRI's 3–6° difference between legs flexed over a cushion and legs straight. The other
sizes are assumed; this is contrast H of the self-measurement plan.

## Lessons (`breathstar lesson`)

The example lesson's claims are mechanical and the model carries them (slumped: less ribcage;
braced: more; lifted lightly: the belly back; knees bent: more belly). For lessons drawn from real
recordings the pattern so far is: the model carries the mechanical relations (bracing against
proportional tone, the breath as a gauge of effort) and none of the attentional ones (tracing,
which side, integration). "One side breathes more" is a few millilitres either way.

## Slow state over a lesson

The sourced after-effects of respiratory-muscle thixotropy last 3–5 breaths after maximal efforts
(Lima 2019, Homma & Hagbarth 2000), shorter than any lesson step. So, on the evidence, a lesson's
opening and closing rest breathe the same; the before/after changes that `lesson-slow` and the
viewer's slow-state case show (H1 tone residue, H2 use and stillness) are unsourced hypotheses for
exploration, off by default. A before/after recording (self-measurement contrast G) would test them.

## Tried and not adopted

Each is kept as an option, so it can be revisited.

- **An arched boundary for the compartments, as OEP draws it** (`compartments`): makes the lower
  ribcage smaller, not larger.
- **Ribs reaching lower at the side** (`AnatomyModel.lateralRibMargin`): +1–3 points of lower
  ribcage, at a cost to the marker fit.
- **Rib muscles regulated, diaphragm held:** needs the supine rib drive at 0.41, against
  0.90–0.95 measured.
- **The postural factor on the squared upright component** (`uprightSquared`): fits 45° almost
  exactly, but was chosen after looking at 45°, which would stop it being a test.
- **The bend's effect on the domes, solved from a fluid abdomen** (`bendDomeSolved`): makes
  extension worse and erases the side-bend's lung effect (the contents would just flow across).
- **The diaphragm's insertional pull on the costal margin** (`withInsertion`, `breathstar insertion`):
  meant for Estenne 1985's inward lower front with the diaphragm alone, supine. It pushes the lower
  front further out (the lifted margin swings the ribs forward), even with the front fibres nearly
  horizontal (+0.10 mm at 85°; sitting it turns inward, −0.18), and at full Laplace strength it moves
  the healthy seated breath toward the belly (40/15/45 → 33/12/55), away from Mendes.
- **Face down: stiffer flanks** (`flankStiffness`): too slow. **A free lift off the floor**
  (`contactFreeLift`, `contactAnchoring`): fixes face down (44%) only together with no postural
  loss, and breaks side-lying.
