extension OCI.Image.Platform {

    @frozen public struct OS: Equatable, Hashable {
        public let rawValue: String

        public init(_ text: some StringProtocol) throws(OCI.Image.Platform.Component.Error) {
            guard OCI.Image.Platform.isComponent(Substring(text)) else {
                throw .invalid(String(text))
            }
            self.rawValue = String(text)
        }
    }
}

extension OCI.Image.Platform.OS: CustomStringConvertible {
    public var description: String { rawValue }
}
