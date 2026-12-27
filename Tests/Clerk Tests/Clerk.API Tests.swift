import Byte
import Clerk
import Clerk_Test_Support
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing

@Suite struct `Clerk.API Tests` {}

extension `Clerk.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String = "") -> Clerk.Path {
        Clerk.Path(
            Clerk.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the example of an actor is sent and read back`() throws {
        let example = #"{"user_id":"user_1","actor":{"sub":"user_2OEpKhcCN1Lat9NQ0G6puh7q5Rb"}}"#
        let request = try Clerk.API.ActorTokens.Request.Create.coder.parse(json: Self.json(example))
        let call = Clerk.API.Call.actorTokens(.create(.init(request)))
        let sent = try Clerk.API.router.request(for: call)

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/v1/actor_tokens")
        #expect(try Self.members(Self.json(Self.text(sent.content))) == Self.members(Self.json(example)))
        #expect(try Clerk.API.Laws.reads(call))
    }

    @Test
    func `the examples of an API key's claims and scopes are read`() async throws {
        let clerk = Self.answering(
            .ok,
            #"{"object":"api_key","id":"ak_1","type":"api_key","subject":"user_1","name":"key","description":null,"claims":{"foo":"bar"},"scopes":["read","write"],"revoked":false,"revocation_reason":null,"expired":false,"expiration":null,"created_by":null,"last_used_at":null,"created_at":1,"updated_at":2}"#
        )
        let key = try await clerk.apiKey("ak_1").get()

        #expect(key.scopes == ["read", "write"])
        #expect(try key.claims == Self.json(#"{"foo":"bar"}"#))
    }

    @Test
    func `the examples of an instance's origins and subdomains are read`() async throws {
        let clerk = Self.answering(
            .ok,
            #"{"object":"instance","id":"ins_1","environment_type":"development","allowed_origins":["http://localhost:3000","https://some-domain"],"allowed_subdomains":["app.example.com","*.preview.example.com"],"subdomain_allowlist_enabled":true,"workspace_id":"ws_1","max_allowed_users":100}"#
        )
        let settings = try await clerk.instance.get()

        #expect(settings.allowedOrigins == ["http://localhost:3000", "https://some-domain"])
        #expect(settings.allowedSubdomains == ["app.example.com", "*.preview.example.com"])
    }

    @Test(
        arguments: [
            (#"{"errors":[{"code":"resource_not_found","message":"not found","long_message":"Resource not found"}]}"#, "resource_not_found", "Resource not found"),
            (#"{"errors":[{"code":"form_param_missing","message":"is missing"}],"clerk_trace_id":"t"}"#, "form_param_missing", "is missing"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives Clerk's code and words`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let clerk = Self.answering(.notFound, body)

        await #expect(throws: Clerk.Failure.refused(.notFound, code: code, reason: reason)) {
            _ = try await clerk.instance.get()
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = Clerk.Failure.refused(.badRequest, code: "form_param_missing", reason: "no identifier")
        var response = HTTP.Router.Response(status: .ok)
        try Clerk.Failure.refusal.serialize(failure, into: &response)

        #expect(try Clerk.Failure.refusal.parse(&response) == failure)
    }

    @Test(arguments: [
        (Clerk.API.Call.users(.count(.get(.init()))), "/v1/users/count"),
        (Clerk.API.Call.users(.get(.init(userId: "user_1", .init()))), "/v1/users/user_1"),
        (Clerk.API.Call.instance(.get(.init())), "/v1/instance"),
    ])
    func `calls with similar addresses are each read back`(call: Clerk.API.Call, reference: Swift.String) throws {
        #expect(try Clerk.API.router.request(for: call).target.reference == reference)
        #expect(try Clerk.API.Laws.reads(call))
    }
}
