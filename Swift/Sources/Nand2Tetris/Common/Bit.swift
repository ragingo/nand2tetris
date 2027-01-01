struct Bit {
    var value: Bool
}

extension Bit {
    init(_ bit: Bool) {
        self.value = bit
    }

    static var _0: Bit { .init(false) }
    static var _1: Bit { .init(true) }
}

extension Bit: ExpressibleByBooleanLiteral {
    init(booleanLiteral value: Bool) {
        self.init(value)
    }
}

extension Bit: Equatable, Sendable {}
