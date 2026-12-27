public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts1.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Svix: Svix.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Clerk.Failure) -> Clerk.SvixURL
            func delete() async throws(Clerk.Failure)
        }
    }
}

extension ClerkContracts1.Webhooks.Svix: HTTP.Interface {}

extension ClerkContracts1.Webhooks.Svix.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webhooks/svix"
    }
}

extension ClerkContracts1.Webhooks.Svix.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/webhooks/svix"
    }
}
