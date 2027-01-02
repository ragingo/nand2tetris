struct BusGroup<let Count: Int, let Width: Int> {
    typealias BusGoupType = [Count of Bus<Width>]
    let buses: BusGoupType

    init(_ bits: [Width of Bit]) where Count == 1 {
        self.buses = .init { _ in
            Bus<Width>(.init{ bits[$0] })
        }
    }

    init(_ bus: Bus<Width>) where Count == 1 {
        self.buses = .init { _ in bus }
    }

    init<let BusCount: Int>(_ buses: [BusCount of Bus<Width>], offset: Int = 0) {
        self.buses = .init { index in
            buses[offset + index]
        }
    }

    subscript(index: BusGoupType.Index) -> Bus<Width> {
        get {
            precondition(index >= 0 && index < Count)
            return buses[index]
        }
    }
}

extension BusGroup: Equatable {}

typealias BusGroup1x8 = BusGroup<1, 8>
typealias BusGroup4x16 = BusGroup<4, 16>
typealias BusGroup8x16 = BusGroup<8, 16>

extension BusGroup where Count == 1 {
    var bus: Bus<Width> {
        buses[0]
    }
}
