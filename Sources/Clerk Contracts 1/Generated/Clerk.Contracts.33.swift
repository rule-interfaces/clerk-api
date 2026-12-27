public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts1.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reverifications: Reverifications.Interface, Sendable {
        public protocol Interface {
            func get(sessionId: String, reverificationId: String) async throws(Clerk.Failure) -> Clerk.Reverification
        }
    }
}

extension ClerkContracts1.Sessions.Reverifications: HTTP.Interface {}

extension ClerkContracts1.Sessions.Reverifications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sessions"
        \.sessionId
        "reverifications"
        \.reverificationId
    }
}
