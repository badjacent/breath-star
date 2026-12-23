# Status

As of 2026-12-22. All seven stages of the lesson plan
(`docs/LESSON_ADAPTATION.md` §9) are built: configuration → body, the gravity rules, the spine's shape,
lessons as data, slow-state hypotheses, and the viewer playing a lesson. Numbers are in
`docs/RESULTS.md`. `swift test`: 148 tests, 8 known issues.

## Since 2026-11-11

From a second review (2026-12-22):

- **The fitted diaphragm acts at rest only** (`GravityRules.restingDiaphragmCompliance`, test
  `fittedDiaphragmActsAtRestOnly`). The stiffness fitted to the resting volumes had also resisted every
  breath in, where a relaxed diaphragm goes slack. The resting volumes are unchanged, the belly wall's
  gain refits to 0.06, and known issues go from 13 to 8. ASSUMED in form, and chosen after seeing
  those checks fail: two of them (45°'s belly, the floor-side lung) now pass by a hair. See
  `docs/RESULTS.md`.
- **The viewer's resting push uses the settle's own stiffness.** It had used the breath's, whose
  belly wall is already softened for the posture. Lying on the back the belly's resting push is
  5.3 cmH2O, not 1.8.

Fixes from an independent review (2026-12-06):

- **Smaller fixes** (review findings 4–5; tests `ReviewFixes`):
  - share claims in a lesson (`bellyShare`, `ribcageShare`) take `lowerThan` or `higherThan` and mean
    the same whether the other step comes earlier or later. Before, a later step reversed
    `bellyShare` and was skipped by `ribcageShare`;
  - the lesson's "why" removes only the step's own bend, keeping standing's and the legs' shape;
  - the front wall's halves meet at the midline (their shift fades as sin ψ);
  - holding or bending the front wall scales the spring on its halves' shift too;
  - the bend's dome rise now counts in the resting volume. Standing then rests 0.17 L above sitting
    (Attali: about the same), a new known issue (`standingFromTheHips`);
  - the measurement plan's z 13–18 marker is labelled as flank in the model;
  - the viewer's side-lying note: the upper side's lower ribs now move about 1.8 mm (Takashima 1.70).
- **The relaxed diaphragm is fitted** to the resting volumes (0.07 L/cmH2O; belly-wall gain refitted
  0.04 → 0.12), after the pleural fix below left them ~2.5× too large. It trades the volumes for four
  data checks (see Known issues). In a private lesson encoding, one side-difference verdict drops
  from consistent (3 mL) to not represented (1 mL) (working log, private).
- **The pleural field is taken from each lung's centre**, not from the origin at the iliac crests.
  The origin added a false uniform pleural pressure that changed with posture (seated −7.8 cmH2O,
  supine −2.5, face down +2.5). The mediastinum's term had the opposite sign; the floor lung is now the
  smaller at rest. The shares barely move; the resting volumes move a lot (see Known issues). Face
  down now rests below sitting, not 0.25 L above. Tests: `Pleural`.
- **The flanks carry no phasic muscle force.** The calibration had held them at zero with an inward
  force of about −0.4 cmH2O that also survived switching the other muscles off. They now settle
  passively. The lateral wall at the lowest ribs moves more (sitting 0.80 → 0.94 mm) and the front of
  the belly less (3.04 → 2.51 mm). The self-measurement plan's predictions moved; its original table is
  kept and a new one is added.
- **Lesson verdicts** keep their direction. In the built-in example, "lifted lightly, the belly takes
  back what the brace took" now holds by 0.3 points (43.3 vs 43.0%; it was 1.6).

Model changes (each keeps seated and supine unchanged):

- **Flank tone restrains the side wall** (2026-11-24). The flank coordinate is only the flank's own
  bulge beyond what the front and costal margin carry, near zero in a quiet breath, so holding a
  flank used to change nothing. A held flank (factor f > 1) now adds a spring of (f − 1) × that side's
  lower-rib spring on the lateral wall's mean outward motion. The sizing is ASSUMED. Softening (f < 1)
  still acts on the bulge only. Test: `FlankTone`.
- **Sided front abdominal wall** (2026-11-26). The front wall was one coordinate for both halves. Its
  halves now shift with the flanks' difference (`abdomenFrontShift`, factor 1, ASSUMED, resisted like
  the wall). The shift is zero when the flanks move together. Lying on the right side, the floor side's
  chest-wall share goes from 41.9% to 40.1%. Test: `FrontShift`.

Viewer additions (`breathstar viewer`; display only, the mechanics are unchanged):

- **What can be felt** (2026-11-27, `Sources/BreathStarCLI/Felt.swift`). The body senses no volume, so
  the blur can be lit by four other fields on the trunk surface:
  - *stretch*: the wall's area strain;
  - *push*: the tissue's elastic force, as a surface pressure by virtual work;
  - *effort*: the muscles' drive plus what held regions resist;
  - *floor*: each contact's pressure, in cmH2O.

  The stiffness is split into tissue, contact and tone by regenerating the configuration without tone
  and without contacts. "Add the resting load" adds the posture's resting strain (the weight's settle,
  the spine's bend, or the side-lying arc) and the trunk's weight on the floor (35 kg, ASSUMED).
  Lying on the right side, at 90% of the way into the breath (figures of 2026-12-06, not remeasured since), the floor side's share of each field
  (|value| × area) is:
  - stretch 41%, or 59% with the resting load. Most of that comes from the side-lying arc, a geometric
    overlay the mechanics don't use, added as if the wall's girth didn't change;
  - push 50% (53% with the resting load);
  - effort 50%.

  Lying on the back every field splits 50/50. The breath changes floor pressure by up to about
  4 cmH2O against about 110 resting lying on the side (80 on the back, 55 reclined at 45°). The springs
  are linear: real tissue stiffens as it stretches, which these fields can't show. Test: `FeltTests`
  (it also pins the surface units: cm for `surfaceDisplacement`, mm for `sectorMotion`).

  Fixed 2026-12-06 (the review):
  - push and effort are projected with the coordinates' overlap (a ridge-regularised Gram matrix; the
    old one-at-a-time projection did about 3× the forces' work, and an exact one needs pressures of
    thousands of cmH2O, because the near-rigid dilations and sternum carry internal forces no smooth
    surface pressure can);
  - the resting floor load follows the angle (reclined at 45°, the backrest no longer takes the whole
    weight);
  - softening counts as tissue, not negative effort;
  - the slow-state case gets its own split.

  Effort can still show small negative patches where the regularised projection mixes neighbouring
  coordinates.
- **Compare and difference** (2026-11-27). A second blur of another posture and case at the same point
  in the breath, or the point-by-point difference (orange: more in the first; blue: more in the
  comparison).
- **A felt-pattern case lying on the right side** (2026-11-26). It is made up, not a prediction: it
  blends two held bodies over inspiration, so the floor side opens first and then the upper side takes
  more. It is labelled as made up in the viewer.
- **Standing on the right leg** (2026-11-24). Shape and tone are ASSUMED from single-leg-stance studies
  (a lean toward the stance leg, the stance-side flank held lightly); no study measures breathing on one
  leg. Cases: the lean only, the flank held, and a made-up diagonal hold.
- **Playback**: random timing variation per breath (made up, off by default), and the blur in its own
  window for a second display.

## Known issues (the 8 `withKnownIssue` checks)

- **Standing's resting volume** (`standingFromTheHips`, since 2026-12-06): 0.17 L above sitting,
  against "about the same" (Attali 2024; tolerance 0.1 L). It comes from counting the bend's dome rise:
  standing's hip-derived extension (13.5°, from a cushion MRI slope) lowers the domes through the
  assumed bend coupling (0.5).
- **The relaxed diaphragm's fit** (0.07 L/cmH2O at rest, 2026-12-06). Sitting → side (−0.51 L) and
  seated → weightless (−0.55) match. Two checks still fail:
  - sitting → supine is −0.68 L against −0.81 (`supineFRC`): the three can't all be met, because their
    ratios are the model's;
  - the upper hemidiaphragm lying on a side rises (+150 mL) instead of descending (`floorLungPredicted`).

  Details are in `docs/RESULTS.md`.
- **Face down** (`proneRibcageShare`, two checks): the belly takes 76% of the breath and the ribcage 24%; LoMauro 2024
  measured the belly at 42.5%. The size depends on the floor's stiffness, which the fit barely constrains: 88% at
  200 cmH2O/cm instead of 50. The floor holds the chest back more than the belly, and the breath escapes through
  the flanks. See "Weight bearing" below.
- **45°'s path** (`reclinedHeldOut`): the shares at 45° match the data, but the belly is only about a quarter
  of the way from sitting to supine (data 44–50%).
- **Extension at the 9th rib** (`extensionDependsOnWhereTheArchIs`, two checks): an arch moves the
  lateral lower ribs less; one small study (n = 7, at 1.5× tidal volume) found more. In an arch the
  ribs ease; the belly wall and flanks stiffen. A lower-back arch alone moves the lower ribcage more,
  a mid-back arch both levels less (contrasts C and C2 of the self-measurement plan).
- **Patient patterns** (`breathstar patients`, `PatientTests`): the paradoxes themselves hold
  (ribcage inward with the rib muscles paralysed, Mortola 1978; front belly inward with the diaphragm
  paralysed, Higenbottam 1977). The belly paradox sitting, where Kreitzer 1978 saw none, is masked by a patient's expiratory
  abdominals (used upright, much less lying down; size assumed, ~1.5 cmH2O). Estenne 1985's inward lower front
  (diaphragm alone, supine) is met since 2026-11-11 by the costal arch's stiffness (×5, fitted inside
  the window where the seated patient directions hold); the diaphragm's insertional pull doesn't do
  it (`docs/RESULTS.md`).
  Whether each paradox is worse lying down flips with the convention (same drive or same breath),
  so the model doesn't decide it. The older tests of these patterns on the earlier fitted supine body were retired on
  2026-11-11 (superseded by the posture rules).

## Open problems

- **The lower ribcage** is 15% of the seated breath against Mendes's 22% (1.2 SD). Not the
  compartment boundary, not the ribs' lower edge, not the band's stiffness. Closed for now as within
  the spread between people.
- **Weight bearing beyond the trunk.** Face down needs the trunk to rise off the floor as a whole;
  side-lying needs it not to (the hip and shoulder carry the weight). The fraction of weight the
  pelvis and shoulder girdle carry would decide both (`GravityRules.contactAnchoring`), but no
  per-segment weight share has been found. If it has to be fitted to face down, face down stops
  being a test.
- **The upper rib muscles face down.** The postural share (0.4, fitted) treats face down as "not
  upright". Human surface EMG (30 young women, LITERATURE pass 18) finds intercostal and diaphragm
  activity lower prone than supine, so the loss applies face down too, and removing it is not the
  way to fix face down: the answer has to be mechanical.
- **Unsourced sizes:** the tone factors (held ×5, light ×1.5, softened ×0.7), the flank tone's
  spring and the front wall's shift (see above), the trunk's weight on the
  floor (35 kg), the belly wall's
  bulge peak with the knees bent, the bend's dome coupling (0.5), the wall's bend gain, the slow-state hypotheses' sizes (respiratory
  thixotropy is real but measured as volume after-effects lasting a few breaths, not stiffness
  over minutes: LITERATURE pass 15), and every angle in a lesson encoding.
- **Standing** is derived from the hips (`BodyConfiguration.standing`) without the tonic
  abdominal activity standing is known for (Druz & Sharp 1981), which nothing sizes.
- **Arms:** the direction is sourced (unsupported arm elevation takes motion from the upper
  ribcage, more sideways than forward; LITERATURE pass 16), the size is not; not built.
- **Kouyama 2016's lower chest press** (`breathstar kouyama`): the upper ribcage should expand while
  breathing out (−0.14 L). Pressing the sides only gives that sign at any arch strength; pressing the
  whole lower band, front included, needs a very weak arch. Kouyama's hands went from the front to
  the sides, and how the pressure was spread under them isn't reported. Sizes are ~2× too large (the
  nonlinearity below resting volume).
- **Side-lying asymmetry.** Lying on one side, the model's wall motion splits about 40/60
  (floor side/upper side) and the floor-side lung takes about 52% of the air. The floor pins the floor
  side's lateral wall and the floor-side hemidiaphragm does most of the work. Stiffer floors and holds
  don't widen the split much. Nozoe 2014 reports less motion on the floor side, but its sizes are in
  the paywalled full text, so nothing says whether the split should be larger.
- **Not modelled:** the pelvic floor, a posterior abdominal wall, the head and neck, pelvic rocking.

## Next

The model's lesson-scale predictions can only be checked on a body: `reference/SELF_MEASUREMENT_PLAN.md`
lists ten contrasts with the predictions written down first, and `Tools/measure/track.py` tracks skin
markers in a phone video.
