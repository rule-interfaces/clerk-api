public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Billing {
    public struct SubscriptionItems: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Billing {
    public var subscriptionItems: Clerk.Path.Billing.SubscriptionItems { .init(contract: contract) }
}

extension Clerk.Path.Billing.SubscriptionItems {
    public func list(
        paginated: Bool? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        status: ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery.Status? = nil,
        payerType: ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery.PayerType? = nil,
        planId: String? = nil,
        includeFree: Bool? = nil,
        query: String? = nil
    ) async throws(Clerk.Failure) -> Clerk.PaginatedCommerceSubscriptionItemResponse {
        try await self.contract.billing.subscriptionItems.list(
            ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery(
                paginated: paginated,
                limit: limit,
                offset: offset,
                status: status,
                payerType: payerType,
                planId: planId,
                includeFree: includeFree,
                query: query
            )
        )
    }
}
