extension OCI.Image {

    @frozen public struct Platform: Sendable, Equatable, Hashable {
        public let os: OS
        public let architecture: Architecture
        public let variant: String?

        public init(os: OS, architecture: Architecture, variant: String? = nil) {
            self.os = os
            self.architecture = architecture
            self.variant = variant
        }

        public init(_ text: some StringProtocol) throws(Error) {
            let text = String(text)
            guard let first = text.utf8.firstIndex(of: 47) else {
                throw .invalid(text)
            }
            let afterFirst = text.index(after: first)
            let second = text.utf8[afterFirst...].firstIndex(of: 47)
            let variant = second.map { text[text.index(after: $0)...] }
            if let variant, !Self.isComponent(variant) {
                throw .invalid(text)
            }
            do throws(OCI.Image.Platform.Component.Error) {
                try self.init(
                    os: OS(text[..<first]),
                    architecture: Architecture(text[afterFirst..<(second ?? text.endIndex)]),
                    variant: variant.map(String.init)
                )
            } catch {
                throw .invalid(text)
            }
        }
    }
}

extension OCI.Image.Platform {
    static func isComponent(_ text: Substring) -> Bool {
        !text.isEmpty
            && text.utf8.allSatisfy { byte in
                (97...122).contains(byte) || (65...90).contains(byte) || (48...57).contains(byte)
                    || [46, 95, 45].contains(byte)
            }
    }
}

extension OCI.Image.Platform: CustomStringConvertible {
    public var description: String {
        variant.map { "\(os)/\(architecture)/\($0)" } ?? "\(os)/\(architecture)"
    }
}
