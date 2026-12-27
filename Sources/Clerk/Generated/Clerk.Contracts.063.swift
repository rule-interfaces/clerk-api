public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Billing {
    public struct Prices: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Billing {
    public var prices: Clerk.Path.Billing.Prices { .init(contract: contract) }
}

extension Clerk.Path.Billing.Prices {
    public func list(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil, planId: String? = nil) async throws(Clerk.Failure) -> Clerk.PaginatedBillingPriceResponse {
        try await self.contract.billing.prices.list(ClerkContracts2.Billing.Prices.Request.ListQuery(paginated: paginated, limit: limit, offset: offset, planId: planId))
    }

    public func create(
        planId: String,
        currency: String? = nil,
        amount: Int64? = nil,
        annualMonthlyAmount: Int64? = nil,
        description: String? = nil,
        supportedBillingPeriods: ClerkContracts2.Billing.Prices.Request.Create.SupportedBillingPeriods? = nil
    ) async throws(Clerk.Failure) -> Clerk.BillingPriceResponse {
        try await self.contract.billing.prices.create(
            ClerkContracts2.Billing.Prices.Request.Create(
                planId: planId,
                currency: currency,
                amount: amount,
                annualMonthlyAmount: annualMonthlyAmount,
                description: description,
                supportedBillingPeriods: supportedBillingPeriods
            )
        )
    }
}
