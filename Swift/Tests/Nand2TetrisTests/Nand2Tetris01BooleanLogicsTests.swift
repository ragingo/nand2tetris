// swiftlint:disable all

import Testing
@testable import Nand2Tetris

struct Nand2Tetris01BooleanLogicsTests {
    // NAND
    @Test
    func test_nand() {
        #expect(nand(a: ._0, b: ._0) == ._1)
        #expect(nand(a: ._0, b: ._1) == ._1)
        #expect(nand(a: ._1, b: ._0) == ._1)
        #expect(nand(a: ._1, b: ._1) == ._0)
    }

    // NOT
    @Test
    func test_not() {
        #expect(not(._0) == ._1)
        #expect(not(._1) == ._0)
    }

    // AND
    @Test
    func test_and() {
        #expect(and(a: ._0, b: ._0) == ._0)
        #expect(and(a: ._0, b: ._1) == ._0)
        #expect(and(a: ._1, b: ._0) == ._0)
        #expect(and(a: ._1, b: ._1) == ._1)
    }

    // NAND
    @Test
    func test_or() {
        #expect(or(a: ._0, b: ._0) == ._0)
        #expect(or(a: ._0, b: ._1) == ._1)
        #expect(or(a: ._1, b: ._0) == ._1)
        #expect(or(a: ._1, b: ._1) == ._1)
    }

    // XOR
    @Test
    func test_xor() {
        #expect(xor(a: ._0, b: ._0) == ._0)
        #expect(xor(a: ._0, b: ._1) == ._1)
        #expect(xor(a: ._1, b: ._0) == ._1)
        #expect(xor(a: ._1, b: ._1) == ._0)
    }

    // Mux
    @Test
    func test_mux() {
        // sel=0
        #expect(mux(a: ._0, b: ._0, sel: ._0) == ._0)
        #expect(mux(a: ._0, b: ._1, sel: ._0) == ._0)
        #expect(mux(a: ._1, b: ._0, sel: ._0) == ._1)
        #expect(mux(a: ._1, b: ._1, sel: ._0) == ._1)

        // sel=1
        #expect(mux(a: ._0, b: ._0, sel: ._1) == ._0)
        #expect(mux(a: ._0, b: ._1, sel: ._1) == ._1)
        #expect(mux(a: ._1, b: ._0, sel: ._1) == ._0)
        #expect(mux(a: ._1, b: ._1, sel: ._1) == ._1)
    }

    // DMux
    @Test
    func test_dmux() {
        // sel=0
        #expect(dmux(input: ._0, sel: ._0) == (a: ._0, b: ._0))
        #expect(dmux(input: ._1, sel: ._0) == (a: ._1, b: ._0))

        // sel=1
        #expect(dmux(input: ._0, sel: ._1) == (a: ._0, b: ._0))
        #expect(dmux(input: ._1, sel: ._1) == (a: ._0, b: ._1))
    }

    // Not16
    @Test
    func test_not16() {
        _ = {
            let input: [Bit]  = [._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0]
            let output: [Bit] = [._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            #expect(not16(.init(input)) == .init(output))
        }()
        _ = {
            let input: [Bit]  = [._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            let output: [Bit] = [._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0]
            #expect(not16(.init(input)) == .init(output))
        }()
        _ = {
            let input: [Bit]  = [._1, ._1, ._1, ._1, ._0, ._0, ._0, ._0, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            let output: [Bit] = [._0, ._0, ._0, ._0, ._1, ._1, ._1, ._1, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0]
            #expect(not16(.init(input)) == .init(output))
        }()
    }

    // And16
    @Test
    func test_and16() {
        _ = {
            let a: [Bit] = [._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0]
            let b: [Bit] = [._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0]
            let x: [Bit] = [._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0]
            #expect(and16(a: .init(a), b: .init(b)) == .init(x))
        }()
        _ = {
            let a: [Bit] = [._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            let b: [Bit] = [._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            let x: [Bit] = [._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            #expect(and16(a: .init(a), b: .init(b)) == .init(x))
        }()
        _ = {
            let a: [Bit] = [._0, ._1, ._0, ._1, ._0, ._0, ._0, ._0, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            let b: [Bit] = [._1, ._0, ._1, ._0, ._0, ._0, ._0, ._0, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            let x: [Bit] = [._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            #expect(and16(a: .init(a), b: .init(b)) == .init(x))
        }()
    }

    // Or16
    @Test
    func test_or16() {
        _ = {
            let a: [Bit] = [._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0]
            let b: [Bit] = [._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0]
            let x: [Bit] = [._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0, ._0]
            #expect(or16(a: .init(a), b: .init(b)) == .init(x))
        }()
        _ = {
            let a: [Bit] = [._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            let b: [Bit] = [._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            let x: [Bit] = [._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            #expect(or16(a: .init(a), b: .init(b)) == .init(x))
        }()
        _ = {
            let a: [Bit] = [._0, ._1, ._0, ._1, ._0, ._0, ._0, ._0, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            let b: [Bit] = [._1, ._0, ._1, ._0, ._0, ._0, ._0, ._0, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            let x: [Bit] = [._1, ._1, ._1, ._1, ._0, ._0, ._0, ._0, ._1, ._1, ._1, ._1, ._1, ._1, ._1, ._1]
            #expect(or16(a: .init(a), b: .init(b)) == .init(x))
        }()
    }

    // Mux16
    @Test
    func test_mux16() {
        // sel=0
        _ = {
            let a: [Bit] = [._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0]
            let b: [Bit] = [._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1]
            let x: [Bit] = [._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0]
            #expect(mux16(a: .init(a), b: .init(b), sel: ._0) == .init(x))
        }()
        // sel=1
        _ = {
            let a: [Bit] = [._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0]
            let b: [Bit] = [._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1]
            let x: [Bit] = [._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1, ._0, ._1]
            #expect(mux16(a: .init(a), b: .init(b), sel: ._1) == .init(x))
        }()
    }

    // Or8Way
    @Test
    func test_or8way() {
        #expect(or8Way(
            .init(._0), .init(._0), .init(._0), .init(._0), .init(._0), .init(._0), .init(._0), .init(._0)
        ) == ._0)
        #expect(or8Way(
            .init(._1), .init(._0), .init(._1), .init(._0), .init(._1), .init(._0), .init(._1), .init(._0)
        ) == ._1)
        #expect(or8Way(
            .init(._1), .init(._1), .init(._1), .init(._1), .init(._1), .init(._1), .init(._1), .init(._1)
        ) == ._1)
    }

    // Mux4Way16
    @Test
    func test_mux4Way16() {
        let a: Way<16> = .init("1111_0000_0000_0000".bits())
        let b: Way<16> = .init("0000_1111_0000_0000".bits())
        let c: Way<16> = .init("0000_0000_1111_0000".bits())
        let d: Way<16> = .init("0000_0000_0000_1111".bits())

        #expect(mux4Way16(a, b, c, d, sel1: ._0, sel0: ._0) == .init("1111_0000_0000_0000".bits()))
        #expect(mux4Way16(a, b, c, d, sel1: ._0, sel0: ._1) == .init("0000_1111_0000_0000".bits()))
        #expect(mux4Way16(a, b, c, d, sel1: ._1, sel0: ._0) == .init("0000_0000_1111_0000".bits()))
        #expect(mux4Way16(a, b, c, d, sel1: ._1, sel0: ._1) == .init("0000_0000_0000_1111".bits()))
    }

    // Mux8Way16
    @Test
    func test_mux8Way16() {
        let a: Way<16> = .init("1100_0000_0000_0000".bits())
        let b: Way<16> = .init("0011_0000_0000_0000".bits())
        let c: Way<16> = .init("0000_1100_0000_0000".bits())
        let d: Way<16> = .init("0000_0011_0000_0000".bits())
        let e: Way<16> = .init("0000_0000_1100_0000".bits())
        let f: Way<16> = .init("0000_0000_0011_0000".bits())
        let g: Way<16> = .init("0000_0011_0000_1100".bits())
        let h: Way<16> = .init("0000_0011_0000_0011".bits())

        #expect(mux8Way16(a, b, c, d, e, f, g, h, sel2: ._0, sel1: ._0, sel0: ._0) == .init("1100_0000_0000_0000".bits()))
        #expect(mux8Way16(a, b, c, d, e, f, g, h, sel2: ._0, sel1: ._0, sel0: ._1) == .init("0011_0000_0000_0000".bits()))
        #expect(mux8Way16(a, b, c, d, e, f, g, h, sel2: ._0, sel1: ._1, sel0: ._0) == .init("0000_1100_0000_0000".bits()))
        #expect(mux8Way16(a, b, c, d, e, f, g, h, sel2: ._0, sel1: ._1, sel0: ._1) == .init("0000_0011_0000_0000".bits()))
        #expect(mux8Way16(a, b, c, d, e, f, g, h, sel2: ._1, sel1: ._0, sel0: ._0) == .init("0000_0000_1100_0000".bits()))
        #expect(mux8Way16(a, b, c, d, e, f, g, h, sel2: ._1, sel1: ._0, sel0: ._1) == .init("0000_0000_0011_0000".bits()))
        #expect(mux8Way16(a, b, c, d, e, f, g, h, sel2: ._1, sel1: ._1, sel0: ._0) == .init("0000_0011_0000_1100".bits()))
        #expect(mux8Way16(a, b, c, d, e, f, g, h, sel2: ._1, sel1: ._1, sel0: ._1) == .init("0000_0011_0000_0011".bits()))
    }

    // DMux4Way
    @Test
    func test_dmux4Way() {
        // input=0
        #expect(dmux4Way(input: ._0, sel1: ._0, sel0: ._0) == (a: ._0, b: ._0, c: ._0, d: ._0))
        #expect(dmux4Way(input: ._0, sel1: ._0, sel0: ._1) == (a: ._0, b: ._0, c: ._0, d: ._0))
        #expect(dmux4Way(input: ._0, sel1: ._1, sel0: ._0) == (a: ._0, b: ._0, c: ._0, d: ._0))
        #expect(dmux4Way(input: ._0, sel1: ._1, sel0: ._1) == (a: ._0, b: ._0, c: ._0, d: ._0))
        // input=1
        #expect(dmux4Way(input: ._1, sel1: ._0, sel0: ._0) == (a: ._1, b: ._0, c: ._0, d: ._0))
        #expect(dmux4Way(input: ._1, sel1: ._0, sel0: ._1) == (a: ._0, b: ._1, c: ._0, d: ._0))
        #expect(dmux4Way(input: ._1, sel1: ._1, sel0: ._0) == (a: ._0, b: ._0, c: ._1, d: ._0))
        #expect(dmux4Way(input: ._1, sel1: ._1, sel0: ._1) == (a: ._0, b: ._0, c: ._0, d: ._1))
    }

    // DMux8Way
    @Test
    func test_dmux8Way() {
        // input=0
        #expect(dmux8Way(input: ._0, sel2: ._0, sel1: ._0, sel0: ._0) == "0000_0000".bits())
        #expect(dmux8Way(input: ._0, sel2: ._0, sel1: ._0, sel0: ._1) == "0000_0000".bits())
        #expect(dmux8Way(input: ._0, sel2: ._0, sel1: ._1, sel0: ._0) == "0000_0000".bits())
        #expect(dmux8Way(input: ._0, sel2: ._0, sel1: ._1, sel0: ._1) == "0000_0000".bits())
        #expect(dmux8Way(input: ._0, sel2: ._1, sel1: ._0, sel0: ._0) == "0000_0000".bits())
        #expect(dmux8Way(input: ._0, sel2: ._1, sel1: ._0, sel0: ._1) == "0000_0000".bits())
        #expect(dmux8Way(input: ._0, sel2: ._1, sel1: ._1, sel0: ._0) == "0000_0000".bits())
        #expect(dmux8Way(input: ._0, sel2: ._1, sel1: ._1, sel0: ._1) == "0000_0000".bits())
        // input=1
        #expect(dmux8Way(input: ._1, sel2: ._0, sel1: ._0, sel0: ._0) == "1000_0000".bits())
        #expect(dmux8Way(input: ._1, sel2: ._0, sel1: ._0, sel0: ._1) == "0100_0000".bits())
        #expect(dmux8Way(input: ._1, sel2: ._0, sel1: ._1, sel0: ._0) == "0010_0000".bits())
        #expect(dmux8Way(input: ._1, sel2: ._0, sel1: ._1, sel0: ._1) == "0001_0000".bits())
        #expect(dmux8Way(input: ._1, sel2: ._1, sel1: ._0, sel0: ._0) == "0000_1000".bits())
        #expect(dmux8Way(input: ._1, sel2: ._1, sel1: ._0, sel0: ._1) == "0000_0100".bits())
        #expect(dmux8Way(input: ._1, sel2: ._1, sel1: ._1, sel0: ._0) == "0000_0010".bits())
        #expect(dmux8Way(input: ._1, sel2: ._1, sel1: ._1, sel0: ._1) == "0000_0001".bits())
    }
}
