import Testing

@testable import OCI_Image

enum `OCI.Image.Digest Tests` {}

extension `OCI.Image.Digest Tests` {
    @Suite
    struct Test {
        @Test(arguments: [
            "sha256:6c3c624b58dbbcd3c0dd82b4c53f04194d1247c6eebdaab7c610cf7d66709b3b",
            "sha512:401b09eab3c013d4ca54922bb802bec8fd5318192b0a75f201d8b3727429080fb337591abd3e44453b954555b7a0812e1081c39b740293f765eae731f5a65ed1",
            "multihash+base58:QmRZxt2b1FVZPNqd8hsiykDL3TdBDeTSPX9Kv46HmX4Gx8",
            "sha256+b64u:LCa0a2j_xo_5m0U8HTBBNBNCLXBkg7-g-YpeiGJm564",
        ])
        func `a digest from the specification round-trips`(_ value: String) throws {
            let digest = try OCI.Image.Digest(value)
            #expect(digest.description == value)
            #expect(OCI.Image.Digest(rawValue: value) == digest)
        }

        @Test
        func `algorithm and encoded split at the colon`() throws {
            let digest = try OCI.Image.Digest("sha256+b64u:LCa0a2j_xo_5m0U8HTBBNBNCLXBkg7-g-YpeiGJm564")
            #expect(digest.algorithm == "sha256+b64u")
            #expect(digest.encoded == "LCa0a2j_xo_5m0U8HTBBNBNCLXBkg7-g-YpeiGJm564")
        }

        @Test(arguments: [
            "", "sha256", ":abc", "sha256:", "SHA256:abc", "sha256+:abc", "+sha256:abc", "sha256:abc",
            "sha256:6C3C624B58DBBCD3C0DD82B4C53F04194D1247C6EEBDAAB7C610CF7D66709B3B",
            "sha512:abc", "foo:a/b",
        ])
        func `an invalid digest is rejected`(_ value: String) {
            #expect(throws: OCI.Image.Digest.Error.self) { try OCI.Image.Digest(value) }
        }
    }
}
