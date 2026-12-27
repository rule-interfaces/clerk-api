public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2.ApiKeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secret: Secret.Interface, Sendable {
        public protocol Interface {
            func get(apiKeyId: String) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Secret.Reply.Get
        }
    }
}

extension ClerkContracts2.ApiKeys.Secret: HTTP.Interface {}

extension ClerkContracts2.ApiKeys.Secret.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/api_keys"
        \.apiKeyId
        "secret"
    }
}

extension ClerkContracts2.ApiKeys.Secret {
    public enum Reply {}
}

extension ClerkContracts2.ApiKeys.Secret.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var secret: String

        public init(secret: String) {
            self.secret = secret
        }
    }
}
