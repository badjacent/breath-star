import Testing
@testable import BreathStar

/// The fixes of 2026-12-06, from an independent review: the pleural field is taken from each lung's
/// centre (not the origin at the iliac crests), and the flanks carry no phasic muscle force.
@Suite struct Pleural {
    /// Lying on one side, the floor lung is the smaller at rest: the mediastinum moves toward the floor
    /// (Amano 2024: upper lung larger, floor lung smaller). The term had the opposite sign before.
    @Test func floorLungSmallerAtRest() {
        let r = BodyGenerator.general(.rightSideDown).settled
        #expect(r.lung[1] < r.lung[0])
        let l = BodyGenerator.general(.leftSideDown).settled
        #expect(l.lung[0] < l.lung[1])
    }

    /// Face down, the resting volume is below sitting (the origin error put it 0.25 L above).
    @Test func proneBelowSeated() {
        #expect(BodyGenerator.general(.prone).frcChange < 0)
    }

    /// The pleural gradient alone barely changes the resting volume when gravity is switched off
    /// seated: it moves pressure from the apex to the base, not the mean (+0.68 L from the origin error).
    @Test func pleuralGradientAloneIsSmall() {
        var rules = GravityRules(); rules.abdominalGradient = 0
        let sym = BodyGenerator.general(.seated).settling
        let s = sym.settle(gravity: (0, 0, -1), rules: rules)
        #expect(abs(s.lung[0] + s.lung[1]) < 0.3)
    }

    /// The abdominal muscles are relaxed in quiet breathing: no phasic force on the flanks, and
    /// silencing the ribs and diaphragm leaves no force anywhere.
    @Test func flanksHaveNoMuscleForce() {
        for c in [BodyConfiguration.seated, .supine, .rightSideDown, .prone] {
            let b = BodyGenerator.general(c).body
            #expect(b.peakForce[SidedCoordinate.flankL.rawValue] == 0 && b.peakForce[SidedCoordinate.flankR.rawValue] == 0)
            #expect(b.silenced([.ribs, .diaphragm]).peakForce.allSatisfy { $0 == 0 })
        }
    }
}
