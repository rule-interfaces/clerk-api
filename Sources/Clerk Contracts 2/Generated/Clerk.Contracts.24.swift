public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2.Billing.SubscriptionItems {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Discounts: Discounts.Interface, Sendable {
        public protocol Interface {
            func create(
                subscriptionItemId: String,
                _ request: ClerkContracts2.Billing.SubscriptionItems.Discounts.Request.Create
            ) async throws(Clerk.Failure) -> Clerk.CommerceDiscountRedemptionResponse
            func delete(subscriptionItemId: String, discountId: String) async throws(Clerk.Failure) -> Clerk.CommerceDiscountRedemptionResponse
        }
    }
}

extension ClerkContracts2.Billing.SubscriptionItems.Discounts: HTTP.Interface {}

extension ClerkContracts2.Billing.SubscriptionItems.Discounts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/subscription_items"
        \.subscriptionItemId
        "discounts"
        HTTP.Body.json(ClerkContracts2.Billing.SubscriptionItems.Discounts.Request.Create.self)
    }
}

extension ClerkContracts2.Billing.SubscriptionItems.Discounts.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/billing/subscription_items"
        \.subscriptionItemId
        "discounts"
        \.discountId
    }
}

extension ClerkContracts2.Billing.SubscriptionItems.Discounts {
    public enum Request {}
}

extension ClerkContracts2.Billing.SubscriptionItems.Discounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var discountId: String

        public init(discountId: String) {
            self.discountId = discountId
        }
    }
}
