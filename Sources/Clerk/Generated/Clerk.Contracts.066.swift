import Clerk_Contracts_2
public import Clerk_Types
public import Coder
public import IETF_RFC_3339

extension Clerk.Path.Billing {
    public struct SubscriptionItem: Sendable {
        package let contract: ClerkContracts.API
        package let subscriptionItemId: String
    }
}

extension Clerk.Path.Billing {
    public func subscriptionItem(_ subscriptionItemId: String) -> Clerk.Path.Billing.SubscriptionItem { .init(contract: contract, subscriptionItemId: subscriptionItemId) }
}

extension Clerk.Path.Billing.SubscriptionItem {
    public func cancel(endNow: Bool? = nil) async throws(Clerk.Failure) -> Clerk.CommerceSubscriptionItem {
        try await self.contract.billing.subscriptionItems.cancel(subscriptionItemId: self.subscriptionItemId, ClerkContracts2.Billing.SubscriptionItems.Request.CancelQuery(endNow: endNow))
    }

    public func extendFreeTrial(extendTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) async throws(Clerk.Failure) -> Clerk.BillingSubscriptionItem {
        try await self.contract.billing.subscriptionItems.extendFreeTrial(
            subscriptionItemId: self.subscriptionItemId,
            ClerkContracts2.Billing.SubscriptionItems.Request.ExtendFreeTrial(extendTo: extendTo)
        )
    }

    public func priceTransition(fromPriceId: String, toPriceId: String) async throws(Clerk.Failure) -> Clerk.CommercePriceTransitionResponse {
        try await self.contract.billing.subscriptionItems.priceTransition(
            subscriptionItemId: self.subscriptionItemId,
            ClerkContracts2.Billing.SubscriptionItems.Request.PriceTransition(fromPriceId: fromPriceId, toPriceId: toPriceId)
        )
    }
}
