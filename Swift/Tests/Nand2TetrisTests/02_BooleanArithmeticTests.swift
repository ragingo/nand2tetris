import Testing
@testable import Nand2Tetris

struct HalfAdderCase: Sendable {
    let a: Bit
    let b: Bit
    let carry: Bit
    let sum: Bit
}

struct FullAdderCase: Sendable {
    let a: Bit
    let b: Bit
    let c: Bit
    let carry: Bit
    let sum: Bit
}

struct Add16Case: Sendable {
    let a: String
    let b: String
    let sum: String
}

struct Inc16Case: Sendable {
    let input: String
    let output: String
}

struct `02_BooleanArithmeticTests` {
    @Test(arguments: [
        HalfAdderCase(a: ._0, b: ._0, carry: ._0, sum: ._0),
        HalfAdderCase(a: ._0, b: ._1, carry: ._0, sum: ._1),
        HalfAdderCase(a: ._1, b: ._0, carry: ._0, sum: ._1),
        HalfAdderCase(a: ._1, b: ._1, carry: ._1, sum: ._0)
    ])
    func testHalfAdder(_ testCase: HalfAdderCase) {
        #expect(
            halfAdder(a: testCase.a, b: testCase.b)
                == (carry: testCase.carry, sum: testCase.sum)
        )
    }

    @Test(arguments: [
        FullAdderCase(a: ._0, b: ._0, c: ._0, carry: ._0, sum: ._0),
        FullAdderCase(a: ._0, b: ._0, c: ._1, carry: ._0, sum: ._1),
        FullAdderCase(a: ._0, b: ._1, c: ._0, carry: ._0, sum: ._1),
        FullAdderCase(a: ._0, b: ._1, c: ._1, carry: ._1, sum: ._0),
        FullAdderCase(a: ._1, b: ._0, c: ._0, carry: ._0, sum: ._1),
        FullAdderCase(a: ._1, b: ._0, c: ._1, carry: ._1, sum: ._0),
        FullAdderCase(a: ._1, b: ._1, c: ._0, carry: ._1, sum: ._0),
        FullAdderCase(a: ._1, b: ._1, c: ._1, carry: ._1, sum: ._1)
    ])
    func testFullAdder(_ testCase: FullAdderCase) {
        #expect(
            fullAdder(a: testCase.a, b: testCase.b, c: testCase.c)
                == (carry: testCase.carry, sum: testCase.sum)
        )
    }

    @Test(arguments: [
        Add16Case(a: "0000_0000_0000_0000", b: "0000_0000_0000_0000", sum: "0000_0000_0000_0000"),
        Add16Case(a: "0000_0000_0000_0001", b: "0000_0000_0000_0001", sum: "0000_0000_0000_0010"),
        Add16Case(a: "0101_0101_0101_0101", b: "1010_1010_1010_1010", sum: "1111_1111_1111_1111"),
        Add16Case(a: "1111_1111_1111_1111", b: "0000_0000_0000_0001", sum: "0000_0000_0000_0000"),
        Add16Case(a: "0111_1111_1111_1111", b: "0000_0000_0000_0001", sum: "1000_0000_0000_0000")
    ])
    func testAdd16(_ testCase: Add16Case) {
        #expect(
            add16(
                a: Bus16(testCase.a.bits()),
                b: Bus16(testCase.b.bits())
            ) == Bus16(testCase.sum.bits())
        )
    }

    @Test(arguments: [
        Inc16Case(input: "0000_0000_0000_0000", output: "0000_0000_0000_0001"),
        Inc16Case(input: "1111_1111_1111_1111", output: "0000_0000_0000_0000"),
        Inc16Case(input: "0000_0000_0000_1111", output: "0000_0000_0001_0000"),
        Inc16Case(input: "0111_1111_1111_1111", output: "1000_0000_0000_0000"),
        Inc16Case(input: "1010_1010_1010_1010", output: "1010_1010_1010_1011")
    ])
    func testInc16(_ testCase: Inc16Case) {
        #expect(
            inc16(Bus16(testCase.input.bits()))
                == Bus16(testCase.output.bits())
        )
    }
}