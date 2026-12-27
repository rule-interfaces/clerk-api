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
public import JSON_Macros

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AllowlistIdentifiers: AllowlistIdentifiers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ClerkContracts1.AllowlistIdentifiers.Request.ListQuery) async throws(Clerk.Failure) -> [Clerk.AllowlistIdentifier]
            func create(_ request: ClerkContracts1.AllowlistIdentifiers.Request.Create) async throws(Clerk.Failure) -> Clerk.AllowlistIdentifier
            func delete(identifierId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts1.AllowlistIdentifiers: HTTP.Interface {}

extension ClerkContracts1.AllowlistIdentifiers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/allowlist_identifiers"
        HTTP.Query.form(ClerkContracts1.AllowlistIdentifiers.Request.ListQuery.self)
    }
}

extension ClerkContracts1.AllowlistIdentifiers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/allowlist_identifiers"
        HTTP.Body.json(ClerkContracts1.AllowlistIdentifiers.Request.Create.self)
    }
}

extension ClerkContracts1.AllowlistIdentifiers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/allowlist_identifiers"
        \.identifierId
    }
}

extension ClerkContracts1.AllowlistIdentifiers {
    public enum Request {}
}

extension ClerkContracts1.AllowlistIdentifiers.Request {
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

extension ClerkContracts1.AllowlistIdentifiers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var identifier: String
        public var notify: Bool?

        public init(identifier: String, notify: Bool? = nil) {
            self.identifier = identifier
            self.notify = notify
        }
    }
}
