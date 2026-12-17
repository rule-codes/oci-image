extension OCI.Image {

    @frozen public struct Digest: Sendable, Equatable, Hashable, RawRepresentable {
        public let rawValue: String

        public init(_ text: some StringProtocol) throws(Error) {
            let text = String(text)
            guard let colon = text.firstIndex(of: ":") else {
                throw .invalid(text)
            }
            let algorithm = text[..<colon]
            let encoded = text[text.index(after: colon)...]
            guard Self.isAlgorithm(algorithm), Self.isEncoded(encoded) else {
                throw .invalid(text)
            }
            let hexadecimal = encoded.utf8.allSatisfy { (48...57).contains($0) || (97...102).contains($0) }
            switch algorithm {
            case "sha256":
                guard encoded.utf8.count == 64, hexadecimal else { throw .invalid(text) }

            case "sha512":
                guard encoded.utf8.count == 128, hexadecimal else { throw .invalid(text) }

            default:
                break
            }
            self.rawValue = text
        }

        public init?(rawValue: String) {
            do throws(Error) {
                try self.init(rawValue)
            } catch {
                return nil
            }
        }
    }
}

extension OCI.Image.Digest {
    public var algorithm: Substring {
        rawValue[..<(rawValue.firstIndex(of: ":") ?? rawValue.endIndex)]
    }

    public var encoded: Substring {
        rawValue[rawValue.index(after: rawValue.firstIndex(of: ":") ?? rawValue.startIndex)...]
    }
}

extension OCI.Image.Digest {
    private static func isAlphanumeric(_ byte: UInt8) -> Bool {
        (97...122).contains(byte) || (48...57).contains(byte)
    }

    private static func isAlgorithm(_ text: Substring) -> Bool {
        var previousWasSeparator = true
        for byte in text.utf8 {
            if isAlphanumeric(byte) {
                previousWasSeparator = false
            } else if [43, 46, 95, 45].contains(byte), !previousWasSeparator {
                previousWasSeparator = true
            } else {
                return false
            }
        }
        return !previousWasSeparator
    }

    private static func isEncoded(_ text: Substring) -> Bool {
        !text.isEmpty
            && text.utf8.allSatisfy { byte in
                (97...122).contains(byte) || (65...90).contains(byte) || (48...57).contains(byte)
                    || [61, 95, 45].contains(byte)
            }
    }
}

extension OCI.Image.Digest: CustomStringConvertible {
    public var description: String { rawValue }
}
