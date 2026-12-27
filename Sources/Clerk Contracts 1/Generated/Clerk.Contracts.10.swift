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
    public struct Ban: Ban.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ClerkContracts1.Users.Ban.Request.Create) async throws(Clerk.Failure) -> [Clerk.User]
        }
    }
}

extension ClerkContracts1.Users.Ban: HTTP.Interface {}

extension ClerkContracts1.Users.Ban.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users/ban"
        HTTP.Body.json(ClerkContracts1.Users.Ban.Request.Create.self)
    }
}

extension ClerkContracts1.Users.Ban {
    public enum Request {}
}

extension ClerkContracts1.Users.Ban.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userIds: [String]

        public init(userIds: [String]) {
            self.userIds = userIds
        }
    }
}
