#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Clerk_Types
    import Form
    import Testing

    extension Allocations {
        @Test
        func `Shape of a list joined by commas`() {
            let fields = Clerk.Joined<Swift.String>.fields
            Self.record("Clerk.Joined.Fields.shape", expected: 2) {
                Benchmark.consume(fields.shape)
            }
        }
    }
#endif
