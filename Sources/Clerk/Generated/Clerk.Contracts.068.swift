import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Billing.SubscriptionItem {
    public struct Discount: Sendable {
        package let contract: ClerkContracts.API
        package let subscriptionItemId: String
        package let discountId: String
    }
}

extension Clerk.Path.Billing.SubscriptionItem {
    public func discount(_ discountId: String) -> Clerk.Path.Billing.SubscriptionItem.Discount { .init(contract: contract, subscriptionItemId: subscriptionItemId, discountId: discountId) }
}

extension Clerk.Path.Billing.SubscriptionItem.Discount {
    public func delete() async throws(Clerk.Failure) -> Clerk.CommerceDiscountRedemptionResponse {
        try await self.contract.billing.subscriptionItems.discounts.delete(subscriptionItemId: self.subscriptionItemId, discountId: self.discountId)
    }
}
