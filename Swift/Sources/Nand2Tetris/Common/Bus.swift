// 1入力Nビット
struct Bus<let Size: Int> {
    typealias BusType = [Size of Bit]
    var bits: BusType

    init(_ bits: BusType = .init(repeating: ._0)) {
        self.bits = bits
    }

    init<T: BinaryInteger>(from value: T) {
        self.bits = .init { index in
            (value & (1 << index)) != 0 ? ._1 : ._0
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
