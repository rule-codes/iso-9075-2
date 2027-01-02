public import ISO_9075_2
public import Ordinal

extension ISO.`9075`.`2` {
    public enum Laws {}
}

extension ISO.`9075`.`2`.Laws {
    @inlinable
    public static func placeholders<Dialect: ISO.`9075`.`2`.Dialect>(_ dialect: Dialect, at positions: [Ordinal]) -> Bool {
        let spellings = positions.map { dialect.placeholder($0) }
        let distinct = Set(spellings).count
        return spellings == positions.map { dialect.placeholder($0) }
            && !spellings.contains("")
            && (distinct <= 1 || distinct == Set(positions).count)
    }

    @inlinable
    public static func brackets<Dialect: ISO.`9075`.`2`.Dialect>(_ dialect: Dialect) -> Bool {
        [
            dialect.jsonBooleanOpen + dialect.jsonBooleanClose,
            dialect.roundOpen + dialect.roundClose,
            dialect.roundOperandOpen + dialect.roundOperandClose,
            dialect.roundPrecisionOpen + dialect.roundPrecisionClose,
            dialect.caseFoldOpen + dialect.caseFoldClose,
            dialect.dayStartOpen + dialect.dayStartClose,
            dialect.dayAddOpen + dialect.dayAddSeparator + dialect.dayAddClose,
        ].allSatisfy(balanced)
    }

    @inlinable
    internal static func balanced(_ sql: String) -> Bool {
        var depth = 0
        var quoted = false
        for character in sql {
            if character == "'" {
                quoted.toggle()
            } else if !quoted && character == "(" {
                depth += 1
            } else if !quoted && character == ")" {
                guard depth > 0 else { return false }
                depth -= 1
            }
        }
        return depth == 0 && !quoted
    }
}
