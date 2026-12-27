public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Passkeys: Passkeys.Interface, Sendable {
        public protocol Interface {
            func delete(userId: String, passkeyIdentificationId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts1.Users.Passkeys: HTTP.Interface {}

extension ClerkContracts1.Users.Passkeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users"
        \.userId
        "passkeys"
        \.passkeyIdentificationId
    }
}
