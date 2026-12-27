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
    public struct SsoBypassAllowlistUsers: SsoBypassAllowlistUsers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ClerkContracts2.SsoBypassAllowlistUsers.Request.ListQuery) async throws(Clerk.Failure) -> [Clerk.SSOBypassAllowlistUser]
            func create(_ request: ClerkContracts2.SsoBypassAllowlistUsers.Request.Create) async throws(Clerk.Failure) -> Clerk.SSOBypassAllowlistUser
            func delete(userId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts2.SsoBypassAllowlistUsers: HTTP.Interface {}

extension ClerkContracts2.SsoBypassAllowlistUsers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sso_bypass_allowlist_users"
        HTTP.Query.form(ClerkContracts2.SsoBypassAllowlistUsers.Request.ListQuery.self)
    }
}

extension ClerkContracts2.SsoBypassAllowlistUsers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sso_bypass_allowlist_users"
        HTTP.Body.json(ClerkContracts2.SsoBypassAllowlistUsers.Request.Create.self)
    }
}

extension ClerkContracts2.SsoBypassAllowlistUsers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/sso_bypass_allowlist_users"
        \.userId
    }
}

extension ClerkContracts2.SsoBypassAllowlistUsers {
    public enum Request {}
}

extension ClerkContracts2.SsoBypassAllowlistUsers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var enterpriseConnectionId: String?

        public init(enterpriseConnectionId: String? = nil) {
            self.enterpriseConnectionId = enterpriseConnectionId
        }
    }
}

extension ClerkContracts2.SsoBypassAllowlistUsers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String

        public init(userId: String) {
            self.userId = userId
        }
    }
}
