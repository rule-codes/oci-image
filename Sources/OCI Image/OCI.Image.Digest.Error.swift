extension OCI.Image.Digest {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalid(String)
    }
}

extension OCI.Image.Digest.Error: Swift.Hashable {}
