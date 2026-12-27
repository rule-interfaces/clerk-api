public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clients: Clients.Interface, Sendable {
        public protocol Interface {
            var verify: ClerkContracts1.Clients.Verify { get }
            func list(_ query: ClerkContracts1.Clients.Request.ListQuery) async throws(Clerk.Failure) -> [Clerk.Client]
            func get(clientId: String) async throws(Clerk.Failure) -> Clerk.Client
            func revoke(clientId: String) async throws(Clerk.Failure) -> Clerk.RevokedClient
        }
    }
}

extension ClerkContracts1.Clients: HTTP.Interface {}

extension ClerkContracts1.Clients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/clients"
        HTTP.Query.form(ClerkContracts1.Clients.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Clients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/clients"
        \.clientId
    }
}

extension ClerkContracts1.Clients.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/clients"
        \.clientId
        "revoke"
    }
}

extension ClerkContracts1.Clients {
    public enum Request {}
}

extension ClerkContracts1.Clients.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var paginated: Bool?
        public var limit: Int64?
        public var offset: Int64?

        public init(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.paginated = paginated
            self.limit = limit
            self.offset = offset
        }
    }
}
