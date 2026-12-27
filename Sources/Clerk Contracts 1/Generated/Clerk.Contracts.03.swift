public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jwks: Jwks.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Clerk.Failure) -> Clerk.JWKS
        }
    }
}

extension ClerkContracts1.Jwks: HTTP.Interface {}

extension ClerkContracts1.Jwks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/jwks"
    }
}
