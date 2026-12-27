#if HTTPClient
    import Byte
    import Clerk
    import Clerk_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Clerk Tests` {}

    extension `Clerk Tests` {
        @Test
        func `the client sends a whole request to Clerk, with the version and the secret key`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"id":"alid_1"}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Clerk.client(at: Clerk.origin(), key: "sk_test_key", over: network)
            _ = try await Clerk.Path(Clerk.API(over: client)).allowlistIdentifiers.create(identifier: "user@example.com", notify: true)
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.clerk.com/v1/allowlist_identifiers")
            #expect(request.headers[Clerk.Version.field].map(\.text) == ["2026-11-18"])
            #expect(request.headers[.authorization].map(\.text) == ["Bearer sk_test_key"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self) == #"{"identifier":"user@example.com","notify":true}"#)
        }
    }
#endif
