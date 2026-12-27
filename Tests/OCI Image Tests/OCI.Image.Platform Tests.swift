import Testing

@testable import OCI_Image

enum `OCI.Image.Platform Tests` {}

extension `OCI.Image.Platform Tests` {
    @Suite
    struct Test {
        @Test(arguments: ["linux/amd64", "linux/arm64/v8", "linux/arm/v7", "windows/amd64", "linux/ppc64le"])
        func `a platform round-trips`(_ value: String) throws {
            #expect(try OCI.Image.Platform(value).description == value)
        }

        @Test
        func `the parts are read`() throws {
            let platform = try OCI.Image.Platform("linux/arm64/v8")
            #expect(platform.os.rawValue == "linux")
            #expect(platform.architecture.rawValue == "arm64")
            #expect(platform.variant == "v8")
        }

        @Test(arguments: ["", "linux", "linux/", "/amd64", "linux/amd64/", "linux/amd64/v8/x", "lin ux/amd64", "linux/\u{301}amd64", "linux/amd64/\u{301}v8"])
        func `an invalid platform is rejected`(_ value: String) {
            #expect(throws: OCI.Image.Platform.Error.self) { try OCI.Image.Platform(value) }
        }
    }
}
