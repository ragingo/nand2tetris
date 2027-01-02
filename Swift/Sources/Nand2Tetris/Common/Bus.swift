// 1入力Nビット
struct Bus<let Size: Int> {
    typealias BusType = [Size of Bit]
    var bits: BusType

    init(_ bits: BusType = .init(repeating: ._0)) {
        self.bits = bits
    }

    init(_ bus: Bus<Size>) {
        self.bits = bus.bits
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

    var lsb: Bit {
        self.bits[0]
    }

    var msb: Bit {
        self.bits[Size - 1]
    }

    // Swift 6.6-dev (LLVM 48f014d944eab26, Swift e1de4d705f1c0d5) ではコンパイルエラー
    //
    // LiteralExpressions だと
    // [(10 * 20) of Bit] ができる。
    //
    // CompileTimeValues + LiteralExpressions だと
    // @const let a = 10
    // @const let b = 20
    // [(a * b) of Bit] ができる。
    //
    // var upperBits: Bus<(Size / 2)> {
    //     Bus<(Size / 2)>(.init { self.bits[$0 + Size / 2] })
    // }
}

extension Bus {
    static var zero: Self { .init() }
}

extension Bus: Equatable {}

typealias Bus8 = Bus<8>
typealias Bus16 = Bus<16>

extension Bus where Size == 16 {
    var upperBits: Bus8 {
        Bus8(.init { self.bits[$0 + 8] })
    }

    var lowerBits: Bus8 {
        Bus8(.init { self.bits[$0] })
    }

    // var value: UInt16 {
    //     var result: UInt16 = 0
    //     for index in 0..<Size {
    //         if self.bits[index] == ._1 {
    //             result |= (1 << index)
    //         }
    //     }
    //     return result
    // }
}
