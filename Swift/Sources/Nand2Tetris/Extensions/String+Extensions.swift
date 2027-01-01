extension String {
    func bits() -> [Bit] {
        self
            .filter {
                $0 != "_"
            }
            .map {
                switch $0 {
                case "0":
                    return false
                case "1":
                    return true
                default:
                    preconditionFailure()
                }
            }
    }

    func bits<let Size: Int>() -> [Size of Bit] {
        let bits = self.bits()
        return .init { index in
            bits[index]
        }
    }
}
