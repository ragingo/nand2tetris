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
}
