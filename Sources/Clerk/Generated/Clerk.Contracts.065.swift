import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Billing {
    public struct Statements: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Billing {
    public var statements: Clerk.Path.Billing.Statements { .init(contract: contract) }
}

extension Clerk.Path.Billing.Statements {
    public func list(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> Clerk.PaginatedBillingStatementResponse {
        try await self.contract.billing.statements.list(ClerkContracts2.Billing.Statements.Request.ListQuery(paginated: paginated, limit: limit, offset: offset))
    }
}
