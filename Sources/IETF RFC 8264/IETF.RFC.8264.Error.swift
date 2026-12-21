extension IETF.RFC.`8264` {

    public enum Error: Swift.Error, Sendable, Equatable {

        case disallowed(Unicode.Scalar)

        case unassigned(Unicode.Scalar)

        case context(Unicode.Scalar)
    }
}
