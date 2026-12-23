import BreathStar
import Foundation

// What can be felt (2026-11-27, at the user's request: "what is actually felt is the push against
// elasticity, not the volume"). The body has no sense of volume; it senses stretch (spindles, skin),
// tension (tendon organs), effort (the drive itself) and touch (pressure on the floor). The model
// already holds the pieces, so each becomes a field on the trunk surface for the viewer:
//
//   stretch — the wall's area strain: the breath's, plus (optionally) the posture's resting strain:
//             the weight's settle (q at rest under gravity, from weightless) and the spine's bend
//             (stage 4's lengthwise strain; lying on the side, the rest arc, Leilnahari 2011, which
//             the mechanics don't use: a geometric overlay, not a mechanical state). The bend and arc
//             are lengthwise strains, added to area strain as if the wall's girth didn't change
//             (area strain ≈ lengthwise + circumferential, the latter taken as 0: ASSUMED).
//   push    — the tissue's elastic force, K_tissue·q: the passive springs, the costal arch and
//             sternum, the bend's stiffening (Rule B), the deformed floor side. Not the tone (that
//             is muscle: effort) and not the floor (touch).
//   effort  — the muscles: the phasic drive (peak force × activation, the diaphragm's pull on the
//             ribs, any expiratory abdominal push) plus what held regions resist, K_tone·q. The
//             model's holds are stiffnesses, so a hold costs effort only when the breath pushes on it.
//   floor   — each contact spring's pressure, cmH2O: k·(c·q) per area; with the resting load, the
//             trunk's weight spread over the contacts by how squarely each bears it (ASSUMED: 35 kg,
//             half of 70).
//
// A generalised force vector F becomes a surface pressure by virtual work: a pressure field
// p = Σ α_c b_c that does each force's work through its coordinate's normal motion b_c,
// Σ_v p b_d a = F_d. The b_c overlap (four lower-rib coordinates on the same wall), so α comes from the
// Gram matrix G_cd = 0.001 Σ b_c b_d a (cmH2O). Solved exactly, α = G⁻¹F needs pressures of thousands of
// cmH2O alternating in sign: the forces include the near-rigid dilations' and sternum's internal
// reactions, which no smooth surface pressure can carry. So α = (G + λ·mean diag)⁻¹F with λ = 0.01
// (ridge): a field of a few cmH2O that does the forces' work to within ~10–15% (checked lying on
// the right side, 2026-12-06). (Until 2026-12-06 each coordinate was projected alone, α_c = F_c / G_cc:
// that double counts where coordinates overlap, ~3× the forces' work; found by an independent
// review.) Coordinates that barely move the wall (the domes) are left out: their forces go to the
// domes as f / (volume it moves). The model's springs are linear: real tissue stiffens as it
// stretches, which this can't show.

/// The trunk's weight on its supports, cmH2O·cm² (≈ gram-force): half of 70 kg. ASSUMED.
let trunkWeight = 35_000.0

/// How a configuration's stiffness splits: the tissue's own, the floor's, and (by difference) tone.
struct FeltSplit {
    var tissue: [[Double]]
    var contact: [[Double]]
    var springs: [ContactSpring]
    /// Coordinates at rest under gravity (from weightless), for the resting load, and the tissue's force
    /// there: the settle's own stiffness × restQ. (Until 2026-12-22 the breath's stiffness was used, whose belly
    /// wall is already scaled for the posture: supine the belly's push came out 2.9× too small.)
    var restQ: [Double]
    var restForce: [Double]
    /// The posture's resting lengthwise strain per surface vertex beyond the settle (bend, arc).
    var restStrain: [Double]?

    /// The same split with some stiffness counted as tissue (a deformed side is tissue, not tone).
    func addingTissue(_ from: SidedBody, _ to: SidedBody) -> FeltSplit {
        var s = self
        let a = from.stiffnessMatrix, b = to.stiffnessMatrix
        for i in a.indices { for j in a.indices { s.tissue[i][j] += b[i][j] - a[i][j] } }
        return s
    }
}

func feltSplit(_ c: BodyConfiguration, drive: Drive) -> FeltSplit {
    let rules = GravityRules()
    // Effort is stiffness added above the untoned body. Softening (a factor below 1, a slow state
    // below 1) is counted with the tissue: a relaxing muscle's resistance can't be negative effort.
    // (Until 2026-12-06 softening showed as negative effort; found by an independent review.)
    var cn = c
    cn.tone = c.tone.filter { $0.factor < 1 }
    cn.carried = c.carried.map { min($0, 1) }
    let noTone = BodyGenerator.general(cn, drive: drive)
    var cb = cn; cb.contacts = []
    let bare = BodyGenerator.general(cb, drive: drive).body
    let kt = bare.stiffnessMatrix, kn = noTone.body.stiffnessMatrix
    let contact = kn.indices.map { i in kn.indices.map { j in kn[i][j] - kt[i][j] } }
    let springs = bare.contactSprings(c.contacts, gravity: c.gravity, rules: rules)
    // Resting lengthwise strain beyond the settle, per vertex (the surface grid's order).
    let a = bare.anatomy, g = surfaceGrid(a)
    var extra: [Double]? = nil
    if !c.spine.isNeutral {
        extra = (0..<g.count).map { round4(a.wallStrain(z: g.z[$0], psi: g.psi[$0], side: g.side[$0], spine: c.spine).axial) }
    } else if let dep = noTone.body.dependent {
        let arc = SideLyingArc.firmSurface
        extra = (0..<g.count).map { v in
            let p = a.restPoint(z: g.z[v], psi: g.psi[v], side: g.side[v])
            // Bending about the spine (x = 0): + toward the support (convex), − away.
            let toward = dep == .right ? -1.0 : 1.0
            return round4(arc.curvature(g.z[v]) * toward * p.x)
        }
    }
    return FeltSplit(tissue: kt, contact: contact, springs: springs, restQ: noTone.settled.q,
                     restForce: matVec(noTone.settling.stiffnessMatrix, noTone.settled.q), restStrain: extra)
}

func matVec(_ m: [[Double]], _ v: [Double]) -> [Double] { m.map { row in zip(row, v).reduce(0) { $0 + $1.0 * $1.1 } } }

/// The felt quantities for one case's picked frames (keys added to the viewer case).
func feltCase(body: SidedBody, split s: FeltSplit, samples: [SidedSample], drive: Drive) -> [String: Any] {
    let n = SidedCoordinate.count
    let k = body.stiffnessMatrix
    let tone = (0..<n).map { i in (0..<n).map { j in k[i][j] - s.tissue[i][j] - s.contact[i][j] } }
    let a = SidedCoordinate.abdomen.rawValue
    func driveForce(_ t: Double) -> [Double] {
        let act = drive.activation(at: t)
        var f = body.peakForce.map { $0 * act }
        for (side, gv) in body.insertion.enumerated() {
            let p = body.diaphragmPressure(side: side) * act
            for i in 0..<n { f[i] += p * gv[i] }
        }
        if body.expiratoryAbdominalPressure != 0 {
            f[a] -= body.expiratoryAbdominalPressure * body.geometry.own[a] * drive.expiratoryActivation(at: t)
        }
        return f
    }
    let elastic = samples.map { matVec(s.tissue, $0.q).map(round4) }
    let effort = samples.map { smp -> [Double] in
        let held = matVec(tone, smp.q)
        return zip(driveForce(smp.time), held).map { round4($0 + $1) }
    }
    let floor = samples.map { smp in s.springs.map { round4($0.pressure(smp.q)) } }
    // The resting load: the trunk's weight component into each patch, spread over the patches' area,
    // p = W·into / Σ area. (Until 2026-12-06 p = W·into / Σ(into·area): with one patch the angle
    // cancelled, so reclined at 45° the backrest took the whole weight; found by an independent review.)
    // Lying on a side the hip and shoulder carry part of the weight, which this doesn't remove (no
    // source sizes it: the open problem "weight bearing beyond the trunk").
    let bearing = s.springs.reduce(0) { $0 + $1.area }
    var out: [String: Any] = [
        "elastic": elastic, "effort": effort, "floor": floor,
        "restElastic": s.restForce.map(round4), "restQ": s.restQ.map(round4),
        "patches": s.springs.map { sp -> [String: Any] in
            ["z": [sp.z.lowerBound, sp.z.upperBound], "psi": [sp.psi.lowerBound, sp.psi.upperBound],
             "side": sp.side == .left ? 1 : -1, "rest": round4(bearing > 0 ? trunkWeight * sp.into / bearing : 0)]
        },
    ]
    if let r = s.restStrain { out["restStrain"] = r }
    return out
}

/// Area strain of the wall per unit of each coordinate, per vertex: the change in a small surface
/// element's area over its rest area, from the exact surface (central differences).
func strainBasis(_ a: AnatomyModel, _ g: SurfaceGrid, map: CoordinateMap) -> [[Double]] {
    let hz = 0.5, hp = 5.0
    func point(_ z: Double, _ psi: Double, _ side: Side, _ s: AnatomyState) -> (Double, Double, Double) {
        let r = a.restPoint(z: z, psi: psi, side: side)
        let d = a.surfaceDisplacement(z: z, psiDegrees: psi, side: side, s)
        // In the side's own frame (x outward on that side); the displacement in cm.
        return (abs(r.x) + d.x, r.y + d.y, r.z + d.z)
    }
    func area(_ v: Int, _ s: AnatomyState) -> Double {
        let z = g.z[v], p = g.psi[v], sd = g.side[v]
        let a1 = point(z + hz, p, sd, s), a0 = point(z - hz, p, sd, s)
        let b1 = point(z, p + hp, sd, s), b0 = point(z, p - hp, sd, s)
        let u = (a1.0 - a0.0, a1.1 - a0.1, a1.2 - a0.2), w = (b1.0 - b0.0, b1.1 - b0.1, b1.2 - b0.2)
        let cx = u.1 * w.2 - u.2 * w.1, cy = u.2 * w.0 - u.0 * w.2, cz = u.0 * w.1 - u.1 * w.0
        return (cx * cx + cy * cy + cz * cz).squareRoot()
    }
    let rest = (0..<g.count).map { area($0, AnatomyState()) }
    return (0..<map.count).map { i in
        var p = [Double](repeating: 0, count: map.count), m = p
        p[i] = map.steps[i]; m[i] = -map.steps[i]
        let sp = map.state(p), sm = map.state(m)
        return (0..<g.count).map { v in (area(v, sp) - area(v, sm)) / (2 * map.steps[i]) / max(1e-9, rest[v]) }
    }
}

/// The projector from generalised forces to surface-pressure coefficients, α = P·F (see the header).
/// `raw`: each coordinate's normal motion per vertex (cm); `area`: vertex areas (cm²). Coordinates
/// whose Σ b²a is under 1e-4 of the largest are left out (zero rows and columns). The ridge (`ridge` ×
/// the diagonal's mean) trades exact work for a smooth field (see the header).
func gramProjector(_ raw: [[Double]], area: [Double], ridge relativeRidge: Double = 0.01) -> [[Double]] {
    let n = raw.count
    var g = [[Double]](repeating: [Double](repeating: 0, count: n), count: n)
    for c in 0..<n {
        for d in 0..<n {
            var s = 0.0
            for v in 0..<area.count { s += raw[c][v] * raw[d][v] * area[v] }
            g[c][d] = 0.001 * s
        }
    }
    let diag: [Double] = (0..<n).map { g[$0][$0] }
    let peak = diag.max() ?? 0
    let keep: [Int] = (0..<n).filter { diag[$0] > 1e-4 * peak }
    let m = keep.count
    var dsum = 0.0
    for k in keep { dsum += diag[k] }
    let ridge = relativeRidge * dsum / Double(max(1, m))
    // Gauss–Jordan on [G_kept | I].
    var a = [[Double]](repeating: [Double](repeating: 0, count: 2 * m), count: m)
    for i in 0..<m {
        for j in 0..<m { a[i][j] = g[keep[i]][keep[j]] }
        a[i][m + i] = 1
    }
    for i in 0..<m { a[i][i] += ridge }
    for col in 0..<m {
        let piv = (col..<m).max { abs(a[$0][col]) < abs(a[$1][col]) }!
        a.swapAt(col, piv)
        let d = a[col][col]
        for j in 0..<(2 * m) { a[col][j] /= d }
        for r in 0..<m where r != col {
            let f = a[r][col]
            if f != 0 { for j in 0..<(2 * m) { a[r][j] -= f * a[col][j] } }
        }
    }
    var out = [[Double]](repeating: [Double](repeating: 0, count: n), count: n)
    for (i, ci) in keep.enumerated() { for (j, cj) in keep.enumerated() { out[ci][cj] = a[i][m + j] } }
    return out
}
