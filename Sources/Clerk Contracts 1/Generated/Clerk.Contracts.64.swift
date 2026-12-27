public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts1.Organizations.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscription: Subscription.Interface, Sendable {
        public protocol Interface {
            func get(organizationId: String) async throws(Clerk.Failure) -> Clerk.CommerceSubscription
        }
    }
}

extension ClerkContracts1.Organizations.Billing.Subscription: HTTP.Interface {}

extension ClerkContracts1.Organizations.Billing.Subscription.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organizations"
        \.organizationId
        "billing/subscription"
    }
}
