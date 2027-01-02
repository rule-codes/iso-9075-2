import ISO_9075_2_Test_Support
import Testing

extension `ISO 9075 Tests` {
    @Suite struct `Every dialect keeps the laws` {
        @Test func `a placeholder is the same for every position, or different for each`() {
            #expect(ISO.`9075`.`2`.Laws.placeholders(Positional(), at: [1, 2, 10]))
            #expect(ISO.`9075`.`2`.Laws.placeholders(Numbered(), at: [1, 2, 10]))
            #expect(!ISO.`9075`.`2`.Laws.placeholders(Alternating(), at: [1, 2, 3]))
        }

        @Test func `what a dialect opens around an operand it closes`() {
            #expect(ISO.`9075`.`2`.Laws.brackets(Positional()))
            #expect(ISO.`9075`.`2`.Laws.brackets(Engine()))
            #expect(!ISO.`9075`.`2`.Laws.brackets(Unclosed()))
        }
    }
}

private struct Alternating: ISO.`9075`.`2`.Dialect {
    func placeholder(_ position: Ordinal) -> String { position == 2 ? "$2" : "?" }
}

private struct Unclosed: ISO.`9075`.`2`.Dialect {
    func placeholder(_ position: Ordinal) -> String { "?" }
    var caseFoldClose: String { "" }
}
