func halfAdder(a: Bit, b: Bit) -> (carry: Bit, sum: Bit) {
    (
        carry: and(a: a, b: b),
        sum: xor(a: a, b: b)
    )
}

func fullAdder(a: Bit, b: Bit, c: Bit) -> (carry: Bit, sum: Bit) {
    (
        carry: or(
            a: and(a: a, b: b),
            b: and(a: xor(a: a, b: b), b: c)
        ),
        sum: xor(a: xor(a: a, b: b), b: c)
    )
}

func add16(a: Bus16, b: Bus16) -> Bus16 {
    var result = Bus16()
    var carry: Bit = ._0

    for index in 0..<16 {
        let (nextCarry, sum) = fullAdder(
            a: a[index],
            b: b[index],
            c: carry
        )
        result[index] = sum
        carry = nextCarry
    }

    return result
}

func inc16(_ input: Bus16) -> Bus16 {
    add16(
        a: input,
        b: .init(from: 1)
    )
}

func alu(a: Bus16, b: Bus16, zx: Bit, nx: Bit, zy: Bit, ny: Bit, f: Bit, no: Bit) -> (bus:Bus16, zr: Bit, ng: Bit) {
    // if zx == 1 then x = 0 else x = a
    let x1 = mux16(a: a, b: .zero, sel: zx)
    // if zy == 1 then y = 0 else y = b
    let y1 = mux16(a: b, b: .zero, sel: zy)
    // if nx == 1 then x = not x else x = x
    let x2 = mux16(a: x1, b: not16(x1), sel: nx)
    // if ny == 1 then y = not y else y = y
    let y2 = mux16(a: y1, b: not16(y1), sel: ny)
    // if f == 1 then out = x + y else out = x & y
    let out = mux16(
        a: and16(a: x2, b: y2),
        b: add16(a: x2, b: y2),
        sel: f
    )
    // if no == 1 then out = not out else out = out
    let no = mux16(a: out, b: not16(out), sel: no)
    // if out == 0 then zr = 1 else zr = 0
    let zr = not(
        or(
            a: or8Way(.init(no.lowerBits)),
            b: or8Way(.init(no.upperBits))
        )
    )
    // if out < 0 then ng = 1 else ng = 0
    return (bus: no, zr: zr, ng: no.msb)
}
