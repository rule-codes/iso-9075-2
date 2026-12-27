extension ISO.`9075`.`2` {
    enum Quote: UTF8.CodeUnit {
        case character = 0x27
        case identifier = 0x22
    }
}

extension ISO.`9075`.`2`.Quote {
    func quoted(_ text: String) -> String {
        let mark = rawValue
        var count = 2
        for byte in text.utf8 {
            count &+= byte == mark ? 2 : 1
        }
        return String(unsafeUninitializedCapacity: count) { buffer in
            unsafe buffer[0] = mark
            var end = 1
            for byte in text.utf8 {
                if byte == mark {
                    unsafe buffer[end] = mark
                    end &+= 1
                }
                unsafe buffer[end] = byte
                end &+= 1
            }
            unsafe buffer[end] = mark
            return end &+ 1
        }
    }
}
