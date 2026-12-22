extension OCI.Image.Platform.Component {
    @frozen public enum Error: Swift::Error, Equatable {
        case invalid(String)
    }
}

extension OCI.Image.Platform.Component.Error: Swift.Hashable {}
