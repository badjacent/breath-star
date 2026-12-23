# Results

The model's defaults as of 2026-12-22, against each source. Quiet breathing is held at 0.56 L, so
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
upper rib muscles' postural share), 45° and face down are in no fit. The relaxed diaphragm's compliance
is fitted to the resting volumes (2026-12-06) and acts at rest only (2026-12-22, a choice made after
seeing 45°, the floor lung, the supine drive and face down fail, so those four are not clean predictions).
"Before" in the table is 2026-12-06 to 2026-12-22, when it also resisted the breath.

| | model | data |
|---|---|---|
| standing (derived from the hips: lumbar 13.5° more extended than sitting) | 41.1/15.3/43.6; end-expiratory volume **0.17 L above sitting since 2026-12-06** (the bend's dome rise now counts; as sitting before) | a little more ribcage than sitting (Verschakelen 1995, Gómez-Recio 2024); FRC as sitting (Attali 2024) |
| 45°, shares | 35.8/13.5/50.8 (belly barely inside 2 SE of Mendes, whose edge is 50.6; 50.4 before) | Mendes men 31.0/14.3/55.4; LoMauro 2024 belly 52.0 |
| supine, shares | 23.3/9.3/67.3 (24.3/9.4/66.3 before) | Mendes men 19.5/11.5/69.8; Kouyama 2016 14/18/66 |
| side-lying, floor-side lung | 51.7%, barely inside the range (50.5% before; 59.2% before 2026-12-06's fixes, 56.3% after the pleural fix alone) | 51–62% (Amano, Grant) |
| side-lying, floor-side chest wall | moves less (220 vs 340 mL; 213 vs 347 before; 234 vs 326 before the front wall's halves could shift, 2026-11-26) | less, from the lower ribcage and belly (Nozoe 2014; sizes paywalled) |
| sitting → supine, end-expiratory volume | **−0.68 L, fitted; 0.13 short: a known miss** (−0.84 before 2026-12-06, −1.02 after the pleural fix alone) | −0.81 L (Lumb & Nunn) |
| sitting → side, end-expiratory volume | −0.51 L, fitted (−0.40 before 2026-12-06, −0.93 after the pleural fix alone) | −0.46 L |
| seated → weightless, end-expiratory volume | −0.55 L, fitted (−0.42 before 2026-12-06, −1.33 after the pleural fix alone) | about −0.5 L (Elliott 1994, from standing) |
| face down, end-expiratory volume | −0.30 L (+0.25 before 2026-12-06) | below sitting |
| face down, belly | 76.4% (78.3 before; **88.4 with the floor at 200 cmH2O/cm**, which the fit barely tells from 50) | **42.5% (LoMauro 2024): a known miss** |
| supine drive | diaphragm ×1.08, upper rib muscles ×0.65 (×1.11 and ×0.67 before) | parasternals 0.90–0.95 (Wakode), scalenes about halved when inverted, diaphragm unchanged |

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

**2026-12-06, then: the relaxed diaphragm, fitted.** With the pleural fix alone the model's resting
volumes keep the data's pattern: lying on a side changes them as little as weightlessness does, and
weightless/supine is 0.67 against the data's 0.62. They are about 2.5× too large. The diaphragm's own
passive compliance (1.0 L/cmH2O, assumed "slack") is the one stiffness that scales all three. Stiffer
flanks, belly wall or lower ribs don't. It is now fitted, at the user's choice, to the three volumes by
least squares: 0.07 L/cmH2O (sweep 0.05–0.12, flat from 0.06 to 0.08). The refit then moves the belly
wall's gain from 0.04 to 0.12 /cmH2O (χ² 16.3 against 23.4 at 0.04). Contact stiffness is flat (18.0 at
50 against 16.3 at the grid's edge, 200) and stays 50.

What it cost, against the data (known issues until 2026-12-22, next section):
- the floor-side lung, 50.5% against 51–62%;
- 45°'s belly, 50.4% against 55.4 ± 2.4;
- the supine drive, ×1.11 against the 1.1 bound;
- face down's ribcage, 21.7%, below even the loose 22% floor.

What it cost among the model's own assumptions:
- the side-bend's crowded side no longer fills more;
- lying on a side, the upper hemidiaphragm rises a little (+150 mL) instead of descending.

Lying on the back, the belly wall comes out 2.9× softer than sitting (1.43× before). A middle value
(0.15 with the old gain) would have kept the four data checks but fixed only supine. No source sizes
the relaxed diaphragm's compliance.

**2026-12-22: the fitted diaphragm acts at rest only.** The fit had set one linear spring for two
different jobs: how far the abdomen's weight moves the domes at rest, and how much the relaxed sheet
resists each breath in. The volumes only bear on the first. A relaxed diaphragm resists being stretched
(at rest the contents push the domes up and lengthen it) but goes slack as the domes descend. So the
settle keeps 0.07 L/cmH2O and the breath goes back to the assumed slack value, 1.0
(`GravityRules.restingDiaphragmCompliance`). The belly wall's gain refits from 0.12 to 0.06 /cmH2O. Contact stiffness
is still flat (χ² about 15 at 50 against 12.8 at the grid's edge, 200) and stays 50.

- The resting volumes don't change (−0.68, −0.51, −0.55 L).
- Five of the known issues of 2026-12-06 pass again: the floor-side lung, 45°'s belly, the supine
  drive, face down's loose 22% floor and the side-bend's crowded side. The first two pass by a hair.
- The upper hemidiaphragm lying on a side still rises, since that is a resting quantity.
- It costs a little elsewhere: slumped sitting's ribcage falls to 0.81 of upright (0.84 before; data 0.86).
- The supine belly wall is 1.7× softer than sitting, not 2.9×.

This is a stand-in, not a derived law. Two values for two directions approximate one curved
length–tension law, and it was chosen after seeing the checks fail. Lying down, the breath starts from
a stretched sheet, so its real resistance there is probably between the two.

## The spine's shape (`breathstar stage4`)

| | model | data |
|---|---|---|
| slumped / upright ribcage volume | 0.81 (0.84 before 2026-12-22) | 0.86 (Hazaki & Okada) |
| rotation 30°: lateral motion at the axilla | less (1.81 → 1.48 mm) | less (sitting-posture study, n = 7) |
| extension 15°: lateral motion at the 9th rib | less | **more (same study): a known miss** |
| side-bend 20°: wall | the open side moves more (293 vs 267 mL) | no data |
| side-bend 20°: lungs | the crowded side fills more (284 vs 276 mL; even from 2026-12-06 to 2026-12-22) | no data |

## Patients (`breathstar patients`)

One muscle group silenced, sitting and lying. The ribcage moves inward with the rib muscles
paralysed (Mortola 1978) and the front belly with the diaphragm paralysed (Higenbottam 1977); the
lower front moves in while the sides widen with the diaphragm alone, supine (Estenne 1985), since the
costal arch was set to ×5 (`breathstar patients --arch`: the front crosses zero between ×3 and ×4;
the seated patient directions hold to ×6). Whether each paradox is worse lying down depends on
whether the drive or the breath is held. The belly paradox sitting (none upright, Kreitzer 1978) is masked by expiratory abdominals used
upright (~1.5 cmH2O, assumed; `--expiratory`).

## Legs (`breathstar legs`)

Knees bent, feet standing: the belly share rises 1.5 points, and the **low** belly moves ~24% more
(3.45 → 4.27 mm) while the high belly doesn't. The lumbar-flexion rule (0.15 × hip flexion) sits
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
