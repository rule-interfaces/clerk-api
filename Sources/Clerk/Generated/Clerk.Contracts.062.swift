public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Billing {
    public struct Plans: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Billing {
    public var plans: Clerk.Path.Billing.Plans { .init(contract: contract) }
}

extension Clerk.Path.Billing.Plans {
    public func list(
        paginated: Bool? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        payerType: ClerkContracts2.Billing.Plans.Request.ListQuery.PayerType? = nil
    ) async throws(Clerk.Failure) -> Clerk.PaginatedCommercePlanResponse {
        try await self.contract.billing.plans.list(ClerkContracts2.Billing.Plans.Request.ListQuery(paginated: paginated, limit: limit, offset: offset, payerType: payerType))
    }
}
