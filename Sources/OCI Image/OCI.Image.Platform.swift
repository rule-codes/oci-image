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
            let parts = text.split(separator: "/", omittingEmptySubsequences: false)
            guard parts.count == 2 || parts.count == 3 else {
                throw .invalid(text)
            }
            if parts.count == 3, !Self.isComponent(parts[2]) {
                throw .invalid(text)
            }
            do throws(OCI.Image.Platform.Component.Error) {
                try self.init(
                    os: OS(parts[0]),
                    architecture: Architecture(parts[1]),
                    variant: parts.count == 3 ? String(parts[2]) : nil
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
        [os.rawValue, architecture.rawValue, variant].compactMap(\.self).joined(separator: "/")
    }
}
