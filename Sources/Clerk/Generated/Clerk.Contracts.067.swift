import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Billing.SubscriptionItem {
    public struct Discounts: Sendable {
        package let contract: ClerkContracts.API
        package let subscriptionItemId: String
    }
}

extension Clerk.Path.Billing.SubscriptionItem {
    public var discounts: Clerk.Path.Billing.SubscriptionItem.Discounts { .init(contract: contract, subscriptionItemId: subscriptionItemId) }
}

extension Clerk.Path.Billing.SubscriptionItem.Discounts {
    public func create(discountId: String) async throws(Clerk.Failure) -> Clerk.CommerceDiscountRedemptionResponse {
        try await self.contract.billing.subscriptionItems.discounts.create(
            subscriptionItemId: self.subscriptionItemId,
            ClerkContracts2.Billing.SubscriptionItems.Discounts.Request.Create(discountId: discountId)
        )
    }
}
