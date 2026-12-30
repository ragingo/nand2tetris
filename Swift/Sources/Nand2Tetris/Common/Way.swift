struct Way<let Size: Int> {
    let bus: Bus<Size>

    init(_ bits: [Size of Bit]) {
        self.bus = .init(bits)
    }

    init(_ bits: [Bit]) {
        precondition(bits.count == Size)
        self.bus = .init(bits)
    }

    init(_ bits: Bit...) {
        precondition(bits.count == Size)
        self.bus = .init(bits)
    }
}

extension Way where Size == 1 {
    var bit: Bit {
        bus.bits[0]
    }
}

extension Way: Equatable {}

typealias Way1 = Way<1>
typealias Way16 = Way<16>
