import Testing
@testable import Nand2Tetris

struct BinaryLogicCase: Sendable {
    let a: Bit
    let b: Bit
    let expected: Bit
}

struct BinaryBusCase: Sendable {
    let a: String
    let b: String
    let expected: String
}

struct UnaryBusCase: Sendable {
    let input: String
    let expected: String
}

struct MuxCase: Sendable {
    let a: String
    let b: String
    let sel: Bit
    let expected: String
}

struct Mux4WayCase: Sendable {
    let sel1: Bit
    let sel0: Bit
    let expected: String
}

struct Mux8WayCase: Sendable {
    let sel2: Bit
    let sel1: Bit
    let sel0: Bit
    let expected: String
}

struct DMuxCase: Sendable {
    let input: Bit
    let sel: Bit
    let a: Bit
    let b: Bit
}

struct DMux4WayCase: Sendable {
    let input: Bit
    let sel1: Bit
    let sel0: Bit
    let a: Bit
    let b: Bit
    let c: Bit
    let d: Bit
}

struct DMux8WayCase: Sendable {
    let input: Bit
    let sel2: Bit
    let sel1: Bit
    let sel0: Bit
    let expected: String
}

struct `01_BooleanLogicsTests` {
    @Test(arguments: [
        BinaryLogicCase(a: ._0, b: ._0, expected: ._1),
        BinaryLogicCase(a: ._0, b: ._1, expected: ._1),
        BinaryLogicCase(a: ._1, b: ._0, expected: ._1),
        BinaryLogicCase(a: ._1, b: ._1, expected: ._0)
    ])
    func nandGate(_ testCase: BinaryLogicCase) {
        #expect(nand(a: testCase.a, b: testCase.b) == testCase.expected)
    }

    @Test(arguments: [false, true])
    func notGate(input: Bool) {
        #expect(not(Bit(input)) == Bit(!input))
    }

    @Test(arguments: [
        BinaryLogicCase(a: ._0, b: ._0, expected: ._0),
        BinaryLogicCase(a: ._0, b: ._1, expected: ._0),
        BinaryLogicCase(a: ._1, b: ._0, expected: ._0),
        BinaryLogicCase(a: ._1, b: ._1, expected: ._1)
    ])
    func andGate(_ testCase: BinaryLogicCase) {
        #expect(and(a: testCase.a, b: testCase.b) == testCase.expected)
    }

    @Test(arguments: [
        BinaryLogicCase(a: ._0, b: ._0, expected: ._0),
        BinaryLogicCase(a: ._0, b: ._1, expected: ._1),
        BinaryLogicCase(a: ._1, b: ._0, expected: ._1),
        BinaryLogicCase(a: ._1, b: ._1, expected: ._1)
    ])
    func orGate(_ testCase: BinaryLogicCase) {
        #expect(or(a: testCase.a, b: testCase.b) == testCase.expected)
    }

    @Test(arguments: [
        BinaryLogicCase(a: ._0, b: ._0, expected: ._0),
        BinaryLogicCase(a: ._0, b: ._1, expected: ._1),
        BinaryLogicCase(a: ._1, b: ._0, expected: ._1),
        BinaryLogicCase(a: ._1, b: ._1, expected: ._0)
    ])
    func xorGate(_ testCase: BinaryLogicCase) {
        #expect(xor(a: testCase.a, b: testCase.b) == testCase.expected)
    }

    @Test(arguments: [
        MuxCase(a: "0000_0000_0000_0000", b: "1111_1111_1111_1111", sel: ._0, expected: "0000_0000_0000_0000"),
        MuxCase(a: "0000_0000_0000_0000", b: "1111_1111_1111_1111", sel: ._1, expected: "1111_1111_1111_1111"),
        MuxCase(a: "1010_1010_1010_1010", b: "0101_0101_0101_0101", sel: ._0, expected: "1010_1010_1010_1010"),
        MuxCase(a: "1010_1010_1010_1010", b: "0101_0101_0101_0101", sel: ._1, expected: "0101_0101_0101_0101")
    ])
    func mux(_ testCase: MuxCase) {
        #expect(
            mux16(
                a: Bus16(testCase.a.bits()),
                b: Bus16(testCase.b.bits()),
                sel: testCase.sel
            ) == Bus16(testCase.expected.bits())
        )
    }

    @Test(arguments: [
        DMuxCase(input: ._0, sel: ._0, a: ._0, b: ._0),
        DMuxCase(input: ._0, sel: ._1, a: ._0, b: ._0),
        DMuxCase(input: ._1, sel: ._0, a: ._1, b: ._0),
        DMuxCase(input: ._1, sel: ._1, a: ._0, b: ._1)
    ])
    func dmuxGate(_ testCase: DMuxCase) {
        #expect(
            dmux(input: testCase.input, sel: testCase.sel)
                == (a: testCase.a, b: testCase.b)
        )
    }

    @Test(arguments: [
        UnaryBusCase(input: "0000_0000_0000_0000", expected: "1111_1111_1111_1111"),
        UnaryBusCase(input: "1111_1111_1111_1111", expected: "0000_0000_0000_0000"),
        UnaryBusCase(input: "1111_0000_1111_1111", expected: "0000_1111_0000_0000")
    ])
    func not16(_ testCase: UnaryBusCase) {
        #expect(
            Nand2Tetris.not16(Bus16(testCase.input.bits()))
                == Bus16(testCase.expected.bits())
        )
    }

    @Test(arguments: [
        BinaryBusCase(a: "0000_0000_0000_0000", b: "0000_0000_0000_0000", expected: "0000_0000_0000_0000"),
        BinaryBusCase(a: "1111_1111_1111_1111", b: "1111_1111_1111_1111", expected: "1111_1111_1111_1111"),
        BinaryBusCase(a: "0101_0000_1111_1111", b: "1010_0000_1111_1111", expected: "0000_0000_1111_1111")
    ])
    func and16(_ testCase: BinaryBusCase) {
        #expect(
            Nand2Tetris.and16(
                a: Bus16(testCase.a.bits()),
                b: Bus16(testCase.b.bits())
            )
                == Bus16(testCase.expected.bits())
        )
    }

    @Test(arguments: [
        BinaryBusCase(a: "0000_0000_0000_0000", b: "0000_0000_0000_0000", expected: "0000_0000_0000_0000"),
        BinaryBusCase(a: "1111_1111_1111_1111", b: "1111_1111_1111_1111", expected: "1111_1111_1111_1111"),
        BinaryBusCase(a: "0101_0000_1111_1111", b: "1010_0000_1111_1111", expected: "1111_0000_1111_1111")
    ])
    func or16(_ testCase: BinaryBusCase) {
        #expect(
            Nand2Tetris.or16(
                a: Bus16(testCase.a.bits()),
                b: Bus16(testCase.b.bits())
            )
                == Bus16(testCase.expected.bits())
        )
    }

    @Test(arguments: [
        "0000_0000",
        "1010_1010",
        "1111_1111"
    ])
    func or8Way(input: String) {
        let expected: Bit = input.contains("1") ? ._1 : ._0
        #expect(Nand2Tetris.or8Way(BusGroup1x8(input.bits())) == expected)
    }

    @Test(arguments: [
        Mux4WayCase(sel1: ._0, sel0: ._0, expected: "1111_0000_0000_0000"),
        Mux4WayCase(sel1: ._0, sel0: ._1, expected: "0000_1111_0000_0000"),
        Mux4WayCase(sel1: ._1, sel0: ._0, expected: "0000_0000_1111_0000"),
        Mux4WayCase(sel1: ._1, sel0: ._1, expected: "0000_0000_0000_1111")
    ])
    func mux4Way16(_ testCase: Mux4WayCase) {
        let buses: [4 of Bus16] = [
            Bus16("1111_0000_0000_0000".bits()),
            Bus16("0000_1111_0000_0000".bits()),
            Bus16("0000_0000_1111_0000".bits()),
            Bus16("0000_0000_0000_1111".bits())
        ]

        #expect(
            Nand2Tetris.mux4Way16(
                BusGroup4x16(buses),
                sel1: testCase.sel1,
                sel0: testCase.sel0
            ) == Bus16(testCase.expected.bits())
        )
    }

    @Test(arguments: [
        Mux8WayCase(sel2: ._0, sel1: ._0, sel0: ._0, expected: "1100_0000_0000_0000"),
        Mux8WayCase(sel2: ._0, sel1: ._0, sel0: ._1, expected: "0011_0000_0000_0000"),
        Mux8WayCase(sel2: ._0, sel1: ._1, sel0: ._0, expected: "0000_1100_0000_0000"),
        Mux8WayCase(sel2: ._0, sel1: ._1, sel0: ._1, expected: "0000_0011_0000_0000"),
        Mux8WayCase(sel2: ._1, sel1: ._0, sel0: ._0, expected: "0000_0000_1100_0000"),
        Mux8WayCase(sel2: ._1, sel1: ._0, sel0: ._1, expected: "0000_0000_0011_0000"),
        Mux8WayCase(sel2: ._1, sel1: ._1, sel0: ._0, expected: "0000_0011_0000_1100"),
        Mux8WayCase(sel2: ._1, sel1: ._1, sel0: ._1, expected: "0000_0011_0000_0011")
    ])
    func mux8Way16(_ testCase: Mux8WayCase) {
        let buses: [8 of Bus16] = [
            Bus16("1100_0000_0000_0000".bits()),
            Bus16("0011_0000_0000_0000".bits()),
            Bus16("0000_1100_0000_0000".bits()),
            Bus16("0000_0011_0000_0000".bits()),
            Bus16("0000_0000_1100_0000".bits()),
            Bus16("0000_0000_0011_0000".bits()),
            Bus16("0000_0011_0000_1100".bits()),
            Bus16("0000_0011_0000_0011".bits())
        ]

        #expect(
            Nand2Tetris.mux8Way16(
                BusGroup8x16(buses),
                sel2: testCase.sel2,
                sel1: testCase.sel1,
                sel0: testCase.sel0
            ) == Bus16(testCase.expected.bits())
        )
    }

    @Test(arguments: [
        DMux4WayCase(input: ._0, sel1: ._0, sel0: ._0, a: ._0, b: ._0, c: ._0, d: ._0),
        DMux4WayCase(input: ._0, sel1: ._0, sel0: ._1, a: ._0, b: ._0, c: ._0, d: ._0),
        DMux4WayCase(input: ._0, sel1: ._1, sel0: ._0, a: ._0, b: ._0, c: ._0, d: ._0),
        DMux4WayCase(input: ._0, sel1: ._1, sel0: ._1, a: ._0, b: ._0, c: ._0, d: ._0),
        DMux4WayCase(input: ._1, sel1: ._0, sel0: ._0, a: ._1, b: ._0, c: ._0, d: ._0),
        DMux4WayCase(input: ._1, sel1: ._0, sel0: ._1, a: ._0, b: ._1, c: ._0, d: ._0),
        DMux4WayCase(input: ._1, sel1: ._1, sel0: ._0, a: ._0, b: ._0, c: ._1, d: ._0),
        DMux4WayCase(input: ._1, sel1: ._1, sel0: ._1, a: ._0, b: ._0, c: ._0, d: ._1)
    ])
    func dmux4Way(_ testCase: DMux4WayCase) {
        #expect(
            Nand2Tetris.dmux4Way(
                input: testCase.input,
                sel1: testCase.sel1,
                sel0: testCase.sel0
            ) == (
                a: testCase.a,
                b: testCase.b,
                c: testCase.c,
                d: testCase.d
            )
        )
    }

    @Test(arguments: [
        DMux8WayCase(input: ._0, sel2: ._0, sel1: ._0, sel0: ._0, expected: "0000_0000"),
        DMux8WayCase(input: ._0, sel2: ._0, sel1: ._0, sel0: ._1, expected: "0000_0000"),
        DMux8WayCase(input: ._0, sel2: ._0, sel1: ._1, sel0: ._0, expected: "0000_0000"),
        DMux8WayCase(input: ._0, sel2: ._0, sel1: ._1, sel0: ._1, expected: "0000_0000"),
        DMux8WayCase(input: ._0, sel2: ._1, sel1: ._0, sel0: ._0, expected: "0000_0000"),
        DMux8WayCase(input: ._0, sel2: ._1, sel1: ._0, sel0: ._1, expected: "0000_0000"),
        DMux8WayCase(input: ._0, sel2: ._1, sel1: ._1, sel0: ._0, expected: "0000_0000"),
        DMux8WayCase(input: ._0, sel2: ._1, sel1: ._1, sel0: ._1, expected: "0000_0000"),
        DMux8WayCase(input: ._1, sel2: ._0, sel1: ._0, sel0: ._0, expected: "1000_0000"),
        DMux8WayCase(input: ._1, sel2: ._0, sel1: ._0, sel0: ._1, expected: "0100_0000"),
        DMux8WayCase(input: ._1, sel2: ._0, sel1: ._1, sel0: ._0, expected: "0010_0000"),
        DMux8WayCase(input: ._1, sel2: ._0, sel1: ._1, sel0: ._1, expected: "0001_0000"),
        DMux8WayCase(input: ._1, sel2: ._1, sel1: ._0, sel0: ._0, expected: "0000_1000"),
        DMux8WayCase(input: ._1, sel2: ._1, sel1: ._0, sel0: ._1, expected: "0000_0100"),
        DMux8WayCase(input: ._1, sel2: ._1, sel1: ._1, sel0: ._0, expected: "0000_0010"),
        DMux8WayCase(input: ._1, sel2: ._1, sel1: ._1, sel0: ._1, expected: "0000_0001")
    ])
    func dmux8Way(_ testCase: DMux8WayCase) {
        let output = Nand2Tetris.dmux8Way(
            input: testCase.input,
            sel2: testCase.sel2,
            sel1: testCase.sel1,
            sel0: testCase.sel0
        )

        #expect(
            output.map { $0 == ._1 ? "1" : "0" }.joined()
                == testCase.expected.filter { $0 != "_" }
        )
    }
}
