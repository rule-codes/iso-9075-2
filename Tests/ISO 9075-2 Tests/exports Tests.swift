import ISO_9075_2
import Testing

@Suite
struct `exports Tests` {

    @Test
    func `a type of part 2 is read at its path through this module`() throws {
        let fragment: ISO.`9075`.`2`.Fragment = "SELECT \(ISO.`9075`.`2`.Identifier("title"))"

        #expect(fragment.debugDescription == "SELECT \"title\"")
    }
}
