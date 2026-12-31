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
    .init([
        not(input[0]),
        not(input[1]),
        not(input[2]),
        not(input[3]),
        not(input[4]),
        not(input[5]),
        not(input[6]),
        not(input[7]),
        not(input[8]),
        not(input[9]),
        not(input[10]),
        not(input[11]),
        not(input[12]),
        not(input[13]),
        not(input[14]),
        not(input[15])
    ])
}

func and16(a: Bus16, b: Bus16) -> Bus16 {
    .init([
        and(a: a[0], b: b[0]),
        and(a: a[1], b: b[1]),
        and(a: a[2], b: b[2]),
        and(a: a[3], b: b[3]),
        and(a: a[4], b: b[4]),
        and(a: a[5], b: b[5]),
        and(a: a[6], b: b[6]),
        and(a: a[7], b: b[7]),
        and(a: a[8], b: b[8]),
        and(a: a[9], b: b[9]),
        and(a: a[10], b: b[10]),
        and(a: a[11], b: b[11]),
        and(a: a[12], b: b[12]),
        and(a: a[13], b: b[13]),
        and(a: a[14], b: b[14]),
        and(a: a[15], b: b[15]),
    ])
}

func or16(a: Bus16, b: Bus16) -> Bus16 {
    .init([
        or(a: a[0], b: b[0]),
        or(a: a[1], b: b[1]),
        or(a: a[2], b: b[2]),
        or(a: a[3], b: b[3]),
        or(a: a[4], b: b[4]),
        or(a: a[5], b: b[5]),
        or(a: a[6], b: b[6]),
        or(a: a[7], b: b[7]),
        or(a: a[8], b: b[8]),
        or(a: a[9], b: b[9]),
        or(a: a[10], b: b[10]),
        or(a: a[11], b: b[11]),
        or(a: a[12], b: b[12]),
        or(a: a[13], b: b[13]),
        or(a: a[14], b: b[14]),
        or(a: a[15], b: b[15]),
    ])
}

func mux16(a: Bus16, b: Bus16, sel: Bit) -> Bus16 {
    .init([
        mux(a: a[0], b: b[0], sel: sel),
        mux(a: a[1], b: b[1], sel: sel),
        mux(a: a[2], b: b[2], sel: sel),
        mux(a: a[3], b: b[3], sel: sel),
        mux(a: a[4], b: b[4], sel: sel),
        mux(a: a[5], b: b[5], sel: sel),
        mux(a: a[6], b: b[6], sel: sel),
        mux(a: a[7], b: b[7], sel: sel),
        mux(a: a[8], b: b[8], sel: sel),
        mux(a: a[9], b: b[9], sel: sel),
        mux(a: a[10], b: b[10], sel: sel),
        mux(a: a[11], b: b[11], sel: sel),
        mux(a: a[12], b: b[12], sel: sel),
        mux(a: a[13], b: b[13], sel: sel),
        mux(a: a[14], b: b[14], sel: sel),
        mux(a: a[15], b: b[15], sel: sel),
    ])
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
