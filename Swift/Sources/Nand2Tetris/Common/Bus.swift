// 1入力16ビット
struct Bus<let Size: Int> {
    typealias BusType = [Size of Bit]
    var bits: BusType

    init(_ bits: BusType = .init(repeating: ._0)) {
        self.bits = bits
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
