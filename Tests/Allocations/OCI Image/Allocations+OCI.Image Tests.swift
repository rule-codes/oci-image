#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import OCI_Image
    import Testing

    extension Allocations {
        @Test
        func `OCI.Image.Digest counts`() throws {
            let text = "sha256:6c3c624b58dbbcd3c0dd82b4c53f04194d1247c6eebdaab7c610cf7d66709b3b"
            let digest = try OCI.Image.Digest(text)
            Self.record("OCI.Image.Digest.init(_:)", expected: 0) {
                do { Benchmark.consume(try OCI.Image.Digest(text)) } catch {}
            }
            Self.record("OCI.Image.Digest.algorithm", expected: 0) { Benchmark.consume(digest.algorithm) }
            Self.record("OCI.Image.Digest.encoded", expected: 0) { Benchmark.consume(digest.encoded) }
            Self.record("OCI.Image.Digest.description", expected: 0) { Benchmark.consume(digest.description) }
        }

        @Test
        func `OCI.Image.Platform counts`() throws {
            let os = try OCI.Image.Platform.OS("linux")
            let architecture = try OCI.Image.Platform.Architecture("arm64")
            let platform = try OCI.Image.Platform("linux/arm64/v8")
            Self.record("OCI.Image.Platform.OS.init(_:)", expected: 0) {
                do { Benchmark.consume(try OCI.Image.Platform.OS("linux")) } catch {}
            }
            Self.record("OCI.Image.Platform.OS.description", expected: 0) { Benchmark.consume(os.description) }
            Self.record("OCI.Image.Platform.Architecture.init(_:)", expected: 0) {
                do { Benchmark.consume(try OCI.Image.Platform.Architecture("arm64")) } catch {}
            }
            Self.record("OCI.Image.Platform.Architecture.description", expected: 0) {
                Benchmark.consume(architecture.description)
            }
            Self.record("OCI.Image.Platform.init(os:architecture:variant:)", expected: 0) {
                Benchmark.consume(OCI.Image.Platform(os: os, architecture: architecture, variant: "v8"))
            }
            Self.record("OCI.Image.Platform.init(_:)", expected: 1) {
                do { Benchmark.consume(try OCI.Image.Platform("linux/arm64/v8")) } catch {}
            }
            Self.record("OCI.Image.Platform.description", expected: 1) { Benchmark.consume(platform.description) }
        }
    }
#endif
