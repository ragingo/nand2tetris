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
