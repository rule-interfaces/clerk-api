public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts1.Webhooks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SvixUrl: SvixUrl.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Clerk.Failure) -> Clerk.SvixURL
        }
    }
}

extension ClerkContracts1.Webhooks.SvixUrl: HTTP.Interface {}

extension ClerkContracts1.Webhooks.SvixUrl.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/webhooks/svix_url"
    }
}
