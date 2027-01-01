// 1入力16ビット
struct Bus<let Size: Int> {
    var bits: [Size of Bit]

    init(_ bits: [Size of Bit] = .init(repeating: ._0)) {
        self.bits = bits
    }

    init(_ bits: [Bit] = .init(repeating: ._0, count: Size)) {
        precondition(bits.count == Size)
        self.bits = .init { index in
            bits[index]
        }
    }

    subscript(_ index: Int) -> Bit {
        get {
            precondition(index >= 0 && index < Size)
            return self.bits[index]
        }
        set {
            precondition(index >= 0 && index < Size)
            self.bits[index] = newValue
        }
    }
}

extension Bus: Equatable {}

typealias Bus16 = Bus<16>
