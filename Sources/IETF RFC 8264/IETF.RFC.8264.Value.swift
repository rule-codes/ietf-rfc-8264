public import IETF_RFC_5892
internal import Unicode_Normalization

extension IETF.RFC.`8264` {

    @frozen public enum Value: Hashable, CaseIterable {

        case pvalid

        case freePVal

        case contextj

        case contexto

        case disallowed

        case unassigned
    }
}

extension IETF.RFC.`8264`.Value {

    public init(freeform scalar: Unicode.Scalar) {
        typealias Category = IETF.RFC.`5892`.Category
        if let exception = IETF.RFC.`5892`.Value(exception: scalar) {
            self.init(exception)
        } else if Category.unassigned.contains(scalar) {
            self = .unassigned
        } else if (0x21...0x7E).contains(scalar.value) {
            self = .pvalid
        } else if Category.joinControl.contains(scalar) {
            self = .contextj
        } else if Category.oldHangulJamo.contains(scalar)
            || scalar.properties.isDefaultIgnorableCodePoint
            || scalar.properties.isNoncharacterCodePoint
            || scalar.properties.generalCategory == .control
        {
            self = .disallowed
        } else if Unicode.Normalization.Form.kc.normalize([scalar]) != [scalar] {
            self = .freePVal
        } else {
            self.init(category: scalar.properties.generalCategory)
        }
    }

    init(_ exception: IETF.RFC.`5892`.Value) {
        switch exception {
        case .pvalid: self = .pvalid
        case .contextj: self = .contextj
        case .contexto: self = .contexto
        case .disallowed: self = .disallowed
        case .unassigned: self = .unassigned
        }
    }

    init(category: Unicode.GeneralCategory) {
        switch category {
        case .lowercaseLetter, .uppercaseLetter, .otherLetter, .decimalNumber, .modifierLetter,
            .nonspacingMark, .spacingMark:
            self = .pvalid

        case .titlecaseLetter, .letterNumber, .otherNumber, .enclosingMark, .spaceSeparator,
            .mathSymbol, .currencySymbol, .modifierSymbol, .otherSymbol,
            .connectorPunctuation, .dashPunctuation, .openPunctuation, .closePunctuation,
            .initialPunctuation, .finalPunctuation, .otherPunctuation:
            self = .freePVal

        default:
            self = .disallowed
        }
    }
}
