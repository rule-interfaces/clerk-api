public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts1.Users.Password {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UnsetCompromised: UnsetCompromised.Interface, Sendable {
        public protocol Interface {
            func create(userId: String) async throws(Clerk.Failure) -> Clerk.User
        }
    }
}

extension ClerkContracts1.Users.Password.UnsetCompromised: HTTP.Interface {}

extension ClerkContracts1.Users.Password.UnsetCompromised.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "password/unset_compromised"
    }
}
