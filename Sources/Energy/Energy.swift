@frozen public enum Energy {}

extension Energy: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: 2, mass: 1, time: -2) }
}

extension Energy {
    public typealias Value<Scalar> = Tagged<Energy, Scalar>

    @inlinable
    public static func joules<Scalar>(_ scalar: Scalar) -> Value<Scalar> {
        amount(scalar)
    }
}
