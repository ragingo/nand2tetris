// swiftlint:disable all

func nand(a: Bit, b: Bit) -> Bit {
    a == ._1 && b == ._1 ? ._0 : ._1
}

func not(_ input: Bit) -> Bit {
    nand(a: input, b: input)
}

func and(a: Bit, b: Bit) -> Bit {
    not(nand(a: a, b: b))
}

func or(a: Bit, b: Bit) -> Bit {
    nand(a: not(a), b: not(b))
}

func xor(a: Bit, b: Bit) -> Bit {
    and(
        a: or(a: a, b: b),
        b: nand(a: a, b: b)
    )
}

// Out = (A and not Sel) or (B and Sel)
func mux(a: Bit, b: Bit, sel: Bit) -> Bit {
    or(
        a: and(a: a, b: not(sel)),
        b: and(a: b, b: sel)
    )
}

func dmux(input: Bit, sel: Bit) -> (a: Bit, b: Bit) {
    (
        a: and(a: input, b: not(sel)),
        b: and(a: input, b: sel)
    )
}

func not16(_ input: Bus16) -> Bus16 {
    Bus16(.init { not(input[$0]) })
}

func and16(a: Bus16, b: Bus16) -> Bus16 {
    Bus16(.init { and(a: a[$0], b: b[$0]) })
}

func or16(a: Bus16, b: Bus16) -> Bus16 {
    Bus16(.init { or(a: a[$0], b: b[$0]) })
}

func mux16(a: Bus16, b: Bus16, sel: Bit) -> Bus16 {
    Bus16(.init { mux(a: a[$0], b: b[$0], sel: sel) })
}

func or8Way(_ ways: Way1...) -> Bit {
    precondition(ways.count == 8)
    return or(
        a: or(
            a: or(a: ways[0].bit, b: ways[1].bit),
            b: or(a: ways[2].bit, b: ways[3].bit)
        ),
        b: or(
            a: or(a: ways[4].bit, b: ways[5].bit),
            b: or(a: ways[6].bit, b: ways[7].bit)
        )
    )
}

func mux4Way16(_ ways: Way16..., sel1: Bit, sel0: Bit) -> Bus16 {
    precondition(ways.count == 4)
    return mux16(
        a: mux16(
            a: ways[0].bus,
            b: ways[1].bus,
            sel: sel0
        ),
        b: mux16(
            a: ways[2].bus,
            b: ways[3].bus,
            sel: sel0
        ),
        sel: sel1
    )
}

func mux8Way16(_ ways: Way16..., sel2: Bit, sel1: Bit, sel0: Bit) -> Bus16 {
    precondition(ways.count == 8)
    return mux16(
        a: mux4Way16(ways[0], ways[1], ways[2], ways[3], sel1: sel1, sel0: sel0),
        b: mux4Way16(ways[4], ways[5], ways[6], ways[7], sel1: sel1, sel0: sel0),
        sel: sel2
    )
}

func dmux4Way(input: Bit, sel1: Bit, sel0: Bit) -> (a: Bit, b: Bit, c: Bit, d: Bit) {
    (
        a: dmux(input: dmux(input: input, sel: sel0).a, sel: sel1).a,
        b: dmux(input: dmux(input: input, sel: sel0).b, sel: sel1).a,
        c: dmux(input: dmux(input: input, sel: sel0).a, sel: sel1).b,
        d: dmux(input: dmux(input: input, sel: sel0).b, sel: sel1).b
    )
}

func dmux8Way(input: Bit, sel2: Bit, sel1: Bit, sel0: Bit) -> [Bit] {
    [
        dmux(input: dmux(input: dmux(input: input, sel: sel0).a, sel: sel1).a, sel: sel2).a,
        dmux(input: dmux(input: dmux(input: input, sel: sel0).b, sel: sel1).a, sel: sel2).a,
        dmux(input: dmux(input: dmux(input: input, sel: sel0).a, sel: sel1).b, sel: sel2).a,
        dmux(input: dmux(input: dmux(input: input, sel: sel0).b, sel: sel1).b, sel: sel2).a,
        dmux(input: dmux(input: dmux(input: input, sel: sel0).a, sel: sel1).a, sel: sel2).b,
        dmux(input: dmux(input: dmux(input: input, sel: sel0).b, sel: sel1).a, sel: sel2).b,
        dmux(input: dmux(input: dmux(input: input, sel: sel0).a, sel: sel1).b, sel: sel2).b,
        dmux(input: dmux(input: dmux(input: input, sel: sel0).b, sel: sel1).b, sel: sel2).b
    ]
}
