public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Users.Password {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SetCompromised: SetCompromised.Interface, Sendable {
        public protocol Interface {
            func create(userId: String, _ request: ClerkContracts1.Users.Password.SetCompromised.Request.Create) async throws(Clerk.Failure) -> Clerk.User
        }
    }
}

extension ClerkContracts1.Users.Password.SetCompromised: HTTP.Interface {}

extension ClerkContracts1.Users.Password.SetCompromised.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "password/set_compromised"
        HTTP.Body.json(ClerkContracts1.Users.Password.SetCompromised.Request.Create.self)
    }
}

extension ClerkContracts1.Users.Password.SetCompromised {
    public enum Request {}
}

extension ClerkContracts1.Users.Password.SetCompromised.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var revokeAllSessions: Bool?

        public init(revokeAllSessions: Bool? = nil) {
            self.revokeAllSessions = revokeAllSessions
        }
    }
}
