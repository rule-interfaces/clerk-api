public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SigningKeys: SigningKeys.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ClerkContracts2.SigningKeys.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.SigningKeys
            func promote(signingKeyId: String) async throws(Clerk.Failure) -> Clerk.SigningKey
            func rollback(signingKeyId: String) async throws(Clerk.Failure) -> Clerk.SigningKey
            func revoke(signingKeyId: String) async throws(Clerk.Failure) -> Clerk.SigningKey
        }
    }
}

extension ClerkContracts2.SigningKeys: HTTP.Interface {}

extension ClerkContracts2.SigningKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/signing_keys"
        HTTP.Query.form(ClerkContracts2.SigningKeys.Request.ListQuery.self)
    }
}

extension ClerkContracts2.SigningKeys.Promote: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/signing_keys"
        \.signingKeyId
        "promote"
    }
}

extension ClerkContracts2.SigningKeys.Rollback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/signing_keys"
        \.signingKeyId
        "rollback"
    }
}

extension ClerkContracts2.SigningKeys.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/signing_keys"
        \.signingKeyId
        "revoke"
    }
}

extension ClerkContracts2.SigningKeys {
    public enum Request {}
}

extension ClerkContracts2.SigningKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}
