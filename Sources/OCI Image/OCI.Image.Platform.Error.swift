extension OCI.Image.Platform {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalid(String)
    }
}

extension OCI.Image.Platform.Error: Swift.Hashable {}
