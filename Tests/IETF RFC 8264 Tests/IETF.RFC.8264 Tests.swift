import IETF_RFC_8264
import Testing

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
