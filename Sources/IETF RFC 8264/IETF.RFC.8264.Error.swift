extension IETF.RFC.`8264` {

    public enum Error: Swift.Error, Equatable {

        case disallowed(Unicode.Scalar)

        case unassigned(Unicode.Scalar)

        case context(Unicode.Scalar)
    }
}

extension IETF.RFC.`8264`.Error: Swift.Hashable {}
