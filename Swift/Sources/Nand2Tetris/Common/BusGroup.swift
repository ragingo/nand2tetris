struct BusGroup<let Count: Int, let Width: Int> {
    typealias BusGoupType = [Count of Bus<Width>]
    let buses: BusGoupType

    init(_ bits: [Width of Bit]) where Count == 1 {
        self.buses = .init { _ in
            Bus<Width>(.init{ bits[$0] })
        }
    }

    init(_ bits: [Bit]) where Count == 1 {
        precondition(bits.count == Width)
        self.buses = [.init(bits)]
    }

    init(_ bits: Bit...) where Count == 1 {
        precondition(bits.count == Width)
        self.buses = .init { _ in
            Bus<Width>(.init{ bits[$0] })
        }
    }

    init<let BusCount: Int>(_ buses: [BusCount of Bus<Width>], offset: Int = 0) {
        self.buses = .init { index in
            buses[offset + index]
        }
    }

    subscript(_ index: Int) -> Bus<Width> {
        get {
            precondition(index >= 0 && index < Count)
            return self.buses[index]
        }
    }
}

extension BusGroup: Equatable {}

typealias BusGroup1x8 = BusGroup<1, 8>
typealias BusGroup4x16 = BusGroup<4, 16>
typealias BusGroup8x16 = BusGroup<8, 16>
