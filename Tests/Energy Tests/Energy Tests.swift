import Energy
import Quantity_Test_Support
import Testing

enum `Energy Tests` {}

extension `Energy Tests` {
    @Suite struct `Energy is a kind of quantity in joules` {
        @Test func `Its dimension is length: 2, mass: 1, time: -2`() {
            #expect(Energy.dimension == Quantity.Dimension(length: 2, mass: 1, time: -2))
        }

        @Test func `An amount given in joules keeps its scalar`() {
            #expect(Energy.joules(2.5).underlying == 2.5)
        }

        @Test func `An amount of energy is laid out exactly as its scalar`() {
            #expect(MemoryLayout<Energy.Value<Double>>.size == MemoryLayout<Double>.size)
            #expect(MemoryLayout<Energy.Value<Double>>.stride == MemoryLayout<Double>.stride)
            #expect(MemoryLayout<Energy.Value<Double>>.alignment == MemoryLayout<Double>.alignment)
        }
    }

    enum Sibling: Quantity.Kind {
        static var dimension: Quantity.Dimension { Quantity.Dimension(length: 2, mass: 1, time: -2) }
    }

    @Suite struct `Amounts of energy add, scale and compare as quantity gives every kind` {
        @Test func `Amounts of energy add as quantity gives every kind`() {
            #expect(Quantity.Laws.addition(Energy.self, 2.5, 4.0))
        }

        @Test func `Amounts of energy scale as quantity gives every kind`() {
            #expect(Quantity.Laws.scaling(Energy.self, 2.5, by: 3.0))
        }

        @Test func `Amounts of energy compare as their scalars do`() {
            #expect(Energy.joules(1.0) < Energy.joules(2.0))
            #expect(Energy.joules(2.0) == Energy.joules(2.0))
        }

        @Test func `Amounts of energy never mix with another kind of the same dimension`() {
            #expect(Sibling.dimension == Energy.dimension)
            #expect(Energy.Value<Double>.self != Tagged<Sibling, Double>.self)
        }
    }
}
