#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Clerk
    import Clerk_HTTP_Client
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing

    extension Allocations {
        @Test
        func `Origin of Clerk`() {
            Self.record("Clerk.origin()", expected: 5) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Clerk.origin())
                } catch {}
            }
        }

        @Test
        func `Client with the secret key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.clerk.com")
            let key: Clerk.Key = "sk_test_key"
            Self.record("Clerk.client(at:key:over:)", expected: 12) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Clerk.client(at: origin, key: key, over: network))
                } catch {}
            }
        }
    }
#endif
