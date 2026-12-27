public import Byte
internal import ISO_8601_1
public import Time

extension ISO.`9075`.`2` {
    public enum Literal {}
}

extension ISO.`9075`.`2`.Literal {
    public static func timestamp(_ instant: Time.Instant) throws(ISO.`9075`.`2`.Value.Failure) -> String {
        let dateTime: ISO.`8601`.`1`.DateTime
        do throws(ISO.`8601`.`1`.DateTime.Error) {
            dateTime = try ISO.`8601`.`1`.DateTime(instant)
        } catch {
            throw ISO.`9075`.`2`.Value.Failure("the instant is out of the range of an ISO 8601 date and time")
        }
        var text = ""
        text.reserveCapacity(24)
        pad(dateTime.date.year, 4, into: &text)
        text += "-"
        pad(dateTime.date.month, 2, into: &text)
        text += "-"
        pad(dateTime.date.day, 2, into: &text)
        text += " "
        pad(dateTime.hour, 2, into: &text)
        text += ":"
        pad(dateTime.minute, 2, into: &text)
        text += ":"
        pad(dateTime.second, 2, into: &text)
        text += "."
        pad(dateTime.nanoseconds / 1_000_000, 3, into: &text)
        return text
    }

    public static func instant(_ text: some StringProtocol) throws(ISO.`9075`.`2`.Value.Failure) -> Time.Instant {
        let fields = text.split(omittingEmptySubsequences: false, whereSeparator: { " T-:.".contains($0) })
        guard fields.count == 6 || fields.count == 7,
            fields.allSatisfy({ !$0.isEmpty && $0.utf8.allSatisfy { (0x30...0x39).contains($0) } })
        else {
            throw ISO.`9075`.`2`.Value.Failure("\(text) is not a timestamp")
        }
        let values = fields.prefix(6).compactMap { Int($0) }
        guard values.count == 6 else {
            throw ISO.`9075`.`2`.Value.Failure("\(text) is not a timestamp")
        }
        var nanoseconds = 0
        var place = 100_000_000
        if fields.count == 7 {
            for digit in fields[6].utf8.prefix(9) {
                nanoseconds &+= Int(digit &- 0x30) &* place
                place /= 10
            }
        }
        do throws(ISO.`8601`.`1`.DateTime.Error) {
            return try ISO.`8601`.`1`.DateTime(
                year: values[0],
                month: values[1],
                day: values[2],
                hour: values[3],
                minute: values[4],
                second: values[5],
                nanoseconds: nanoseconds
            ).instant
        } catch {
            throw ISO.`9075`.`2`.Value.Failure("\(text) is not a timestamp")
        }
    }

    private static func pad(_ value: some BinaryInteger, _ width: Int, into text: inout String) {
        let digits = String(value)
        for _ in stride(from: digits.utf8.count, to: width, by: 1) {
            text += "0"
        }
        text += digits
    }
}

extension ISO.`9075`.`2`.Literal {
    public static func character(_ text: String) -> String {
        ISO.`9075`.`2`.Quote.character.quoted(text)
    }

    public static func binary(_ bytes: [Byte]) -> String {
        "X'"
            + bytes.map { byte in
                let hex = String(byte.underlying, radix: 16, uppercase: true)
                return hex.count == 1 ? "0" + hex : hex
            }.joined() + "'"
    }
}
