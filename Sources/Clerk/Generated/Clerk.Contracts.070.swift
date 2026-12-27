import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Billing.Statement {
    public struct PaymentAttempts: Sendable {
        package let contract: ClerkContracts.API
        package let statementId: String
    }
}

extension Clerk.Path.Billing.Statement {
    public var paymentAttempts: Clerk.Path.Billing.Statement.PaymentAttempts { .init(contract: contract, statementId: statementId) }
}

extension Clerk.Path.Billing.Statement.PaymentAttempts {
    public func list(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> Clerk.PaginatedBillingPaymentAttemptResponse {
        try await self.contract.billing.statements.paymentAttempts.list(
            statementId: self.statementId,
            ClerkContracts2.Billing.Statements.PaymentAttempts.Request.ListQuery(paginated: paginated, limit: limit, offset: offset)
        )
    }
}
