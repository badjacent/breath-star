import Foundation
import Testing
@testable import BreathStar

/// Fixes of 2026-12-06 from an independent review (findings 4 and 5; the felt layer's fixes are in
/// the command-line target and checked through the viewer).
@Suite struct ReviewFixes {
    /// A share claim may compare with a later step, in either direction, and says what it means.
    @Test func shareClaimsParseBothWays() throws {
        let json = """
        {"name": "t", "source": "", "before": "a", "after": "b", "steps": [
          {"id": "a", "label": "a", "posture": "supine",
           "claim": {"kind": "bellyShare", "lowerThan": "b", "text": "less belly than b"}},
          {"id": "b", "label": "b", "posture": "supine"}]}
        """
        let lesson = try BreathStar.Lesson.decode(Data(json.utf8))
        guard case .bellyShare(let lower, let higher, _) = lesson.steps[0].claim else { Issue.record("not a belly claim"); return }
        #expect(lower == "b" && higher == nil)
    }

    /// The front wall's halves meet at the midline when they shift.
    @Test func frontShiftContinuousAtMidline() {
        let a = AnatomyModel()
        var s = AnatomyState(); s.abdomenFrontShift = 1
        let l = a.surfaceDisplacement(z: 0.5 * a.costalMargin, psiDegrees: 0, side: .left, s)
        let r = a.surfaceDisplacement(z: 0.5 * a.costalMargin, psiDegrees: 0, side: .right, s)
        #expect(abs(l.y - r.y) < 1e-9)
        let l30 = a.surfaceDisplacement(z: 0.5 * a.costalMargin, psiDegrees: 30, side: .left, s)
        #expect(l30.y > 0)
    }

    /// A held front wall stiffens the spring on its halves' shift as it stiffens the wall.
    @Test func heldFrontStiffensTheShift() {
        let b = BodyGenerator.general(.supine).body
        let held = b.toned([RegionTone(.frontAbdomen, 5)])
        let l = SidedCoordinate.flankL.rawValue
        func shiftK(_ x: SidedBody) -> Double? {
            x.couplings.first { cp in cp.c[l] != 0 && cp.c.enumerated().allSatisfy { $0.offset >= l || $0.element == 0 } }?.k
        }
        let k0 = shiftK(b), k1 = shiftK(held)
        #expect(k0 != nil && k1 != nil)
        if let k0, let k1 { #expect(abs(k1 / k0 - 5) < 1e-6) }
    }

    /// The bend's dome rise counts in the resting volume: slumped sitting rests lower than upright.
    @Test func slumpLowersRestingVolume() {
        var c = BodyConfiguration.seated; c.spine = .slumped
        #expect(BodyGenerator.general(c).frcChange < -0.01)
    }
}
