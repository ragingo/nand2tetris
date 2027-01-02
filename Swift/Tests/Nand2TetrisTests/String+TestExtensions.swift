@testable import Nand2Tetris

extension String {
    private func bitValues() -> [Bit] {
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
        let bits = bitValues()
        return .init { index in
            bits[bits.endIndex - 1 - index]
        }
    }
}
