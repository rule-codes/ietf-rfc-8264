public import IETF_RFC_5892

extension IETF.RFC.`8264` {

    @frozen public struct Freeform: Sendable, Hashable {

        public let scalars: [Unicode.Scalar]

        public init(_ scalars: some Swift.Sequence<Unicode.Scalar>) throws(IETF.RFC.`8264`.Error) {
            let scalars = Array(scalars)
            for index in scalars.indices {
                let scalar = scalars[index]
                switch IETF.RFC.`8264`.Value(freeform: scalar) {
                case .pvalid, .freePVal:
                    continue

                case .contextj, .contexto:
                    guard let rule = IETF.RFC.`5892`.Rule(scalar), rule.allows(at: index, in: scalars) else {
                        throw .context(scalar)
                    }

                case .disallowed:
                    throw .disallowed(scalar)

                case .unassigned:
                    throw .unassigned(scalar)
                }
            }
            self.scalars = scalars
        }
    }
}
