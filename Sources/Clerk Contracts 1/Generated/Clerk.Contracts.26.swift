public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Totp: Totp.Interface, Sendable {
        public protocol Interface {
            func delete(userId: String) async throws(Clerk.Failure) -> ClerkContracts1.Users.Totp.Reply.Delete
        }
    }
}

extension ClerkContracts1.Users.Totp: HTTP.Interface {}

extension ClerkContracts1.Users.Totp.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users"
        \.userId
        "totp"
    }
}

extension ClerkContracts1.Users.Totp {
    public enum Reply {}
}

extension ClerkContracts1.Users.Totp.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var userId: String?

        public init(userId: String? = nil) {
            self.userId = userId
        }
    }
}
