import IETF_RFC_5892
import IETF_RFC_8264
import Testing
import Unicode_Normalization

enum `IETF.RFC.8264 Tests` {}

extension `IETF.RFC.8264 Tests` {
    @Suite struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.8264 Tests`.Test {

    static func scalars(_ text: String) -> [Unicode.Scalar] {
        Array(text.unicodeScalars)
    }
}

extension `IETF.RFC.8264 Tests`.Test {

    static var steps: [(holds: (Unicode.Scalar) -> Bool, value: IETF.RFC.`8264`.Value)] {
        [
            ({ IETF.RFC.`5892`.Value(exception: $0) == .pvalid }, .pvalid),
            ({ IETF.RFC.`5892`.Value(exception: $0) == .contexto }, .contexto),
            ({ IETF.RFC.`5892`.Value(exception: $0) == .disallowed }, .disallowed),
            (IETF.RFC.`5892`.Category.unassigned.contains, .unassigned),
            ({ ("!"..."~").contains($0) }, .pvalid),
            (IETF.RFC.`5892`.Category.joinControl.contains, .contextj),
            (IETF.RFC.`5892`.Category.oldHangulJamo.contains, .disallowed),
            ({ $0.properties.isDefaultIgnorableCodePoint || $0.properties.isNoncharacterCodePoint }, .disallowed),
            ({ $0.properties.generalCategory == .control }, .disallowed),
            ({ Unicode.Normalization.Form.kc.normalize([$0]) != [$0] }, .freePVal),
            (IETF.RFC.`5892`.Category.letterDigits.contains, .pvalid),
            ({ Self.free.contains($0.properties.generalCategory) }, .freePVal),
        ]
    }

    static let free: Set<Unicode.GeneralCategory> = [
        .titlecaseLetter, .letterNumber, .otherNumber, .enclosingMark, .spaceSeparator,
        .mathSymbol, .currencySymbol, .modifierSymbol, .otherSymbol,
        .connectorPunctuation, .dashPunctuation, .openPunctuation, .closePunctuation,
        .initialPunctuation, .finalPunctuation, .otherPunctuation,
    ]
}

extension `IETF.RFC.8264 Tests`.Test.Unit {

    typealias Test = `IETF.RFC.8264 Tests`.Test

    @Test
    func `the derived property of section 8 gives each category its value`() {
        #expect(IETF.RFC.`8264`.Value(freeform: "a") == .pvalid)
        #expect(IETF.RFC.`8264`.Value(freeform: "~") == .pvalid)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{03C0}") == .pvalid)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{00DF}") == .pvalid)
        #expect(IETF.RFC.`8264`.Value(freeform: " ") == .freePVal)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{2666}") == .freePVal)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{2168}") == .freePVal)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{01C5}") == .freePVal)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{200C}") == .contextj)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{00B7}") == .contexto)
    }

    @Test(arguments: ["\u{00AA}", "\u{00B5}", "\u{0132}", "\u{FF21}"] as [Unicode.Scalar])
    func `a letter that NFKC changes is of HasCompat before LetterDigits`(_ scalar: Unicode.Scalar) {
        #expect(IETF.RFC.`8264`.Value(freeform: scalar) == .freePVal)
    }

    @Test
    func `every code point has the value of the first step of section 8 that holds it`() {
        let steps = Test.steps
        let differing = (0...0x10FFFF).compactMap(Unicode.Scalar.init).filter { scalar in
            let step = steps.first { $0.holds(scalar) }
            return IETF.RFC.`8264`.Value(freeform: scalar) != step?.value ?? .disallowed
        }
        #expect(differing == [])
    }

    @Test
    func `a string of allowed code points is of the FreeformClass`() throws {
        #expect(try IETF.RFC.`8264`.Freeform(Test.scalars("Jack of \u{2666}s")).scalars.count == 10)
        #expect(throws: Never.self) { try IETF.RFC.`8264`.Freeform(Test.scalars("l\u{00B7}l")) }
    }
}

extension `IETF.RFC.8264 Tests`.Test.`Edge Case` {

    typealias Test = `IETF.RFC.8264 Tests`.Test

    @Test
    func `ignorable, control, jamo and unassigned code points are refused`() {
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{00AD}") == .disallowed)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{FEFF}") == .disallowed)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{FFFF}") == .disallowed)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{0009}") == .disallowed)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{1100}") == .disallowed)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{3033}") == .disallowed)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{2028}") == .disallowed)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{E000}") == .disallowed)
        #expect(IETF.RFC.`8264`.Value(freeform: "\u{0378}") == .unassigned)
    }

    @Test
    func `a string with a refused code point is not of the FreeformClass`() {
        #expect(throws: IETF.RFC.`8264`.Error.disallowed("\u{00AD}")) {
            try IETF.RFC.`8264`.Freeform(Test.scalars("I\u{00AD}X"))
        }
        #expect(throws: IETF.RFC.`8264`.Error.unassigned("\u{0378}")) {
            try IETF.RFC.`8264`.Freeform(Test.scalars("a\u{0378}"))
        }
        #expect(throws: IETF.RFC.`8264`.Error.context("\u{200D}")) {
            try IETF.RFC.`8264`.Freeform(Test.scalars("a\u{200D}b"))
        }
    }
}
