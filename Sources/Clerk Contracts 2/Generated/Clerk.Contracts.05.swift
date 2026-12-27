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

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RedirectUrls: RedirectUrls.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ClerkContracts2.RedirectUrls.Request.ListQuery) async throws(Clerk.Failure) -> [Clerk.RedirectURL]
            func create(_ request: ClerkContracts2.RedirectUrls.Request.Create) async throws(Clerk.Failure) -> Clerk.RedirectURL
            func get(id: String) async throws(Clerk.Failure) -> Clerk.RedirectURL
            func delete(id: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts2.RedirectUrls: HTTP.Interface {}

extension ClerkContracts2.RedirectUrls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/redirect_urls"
        HTTP.Query.form(ClerkContracts2.RedirectUrls.Request.ListQuery.self)
    }
}

extension ClerkContracts2.RedirectUrls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/redirect_urls"
        HTTP.Body.json(ClerkContracts2.RedirectUrls.Request.Create.self)
    }
}

extension ClerkContracts2.RedirectUrls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/redirect_urls"
        \.id
    }
}

extension ClerkContracts2.RedirectUrls.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/redirect_urls"
        \.id
    }
}

extension ClerkContracts2.RedirectUrls {
    public enum Request {}
}

extension ClerkContracts2.RedirectUrls.Request {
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

extension ClerkContracts2.RedirectUrls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}
