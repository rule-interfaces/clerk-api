import Byte
import Clerk
import Clerk_Test_Support
import Testing

@Suite struct `Clerk.API.Laws Tests` {}

extension `Clerk.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Clerk.API.Call = .apiKeys(.secret(.get(.init(apiKeyId: "ak_1"))))
        let api = Clerk.API(sending: { request in
            guard request.target.reference == "/v1/api_keys/ak_1/secret" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: #"{"secret":"s"}"#.utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Clerk.API.router.request(for: call).target.reference == "/v1/api_keys/ak_1/secret")
        #expect(try Clerk.API.Laws.reads(call))
        #expect(try await Clerk.Path(api).apiKey("ak_1").secret.get().secret == "s")
    }
}
