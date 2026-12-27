import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Billing {
    public struct Statement: Sendable {
        package let contract: ClerkContracts.API
        package let statementId: String
    }
}

extension Clerk.Path.Billing {
    public func statement(_ statementId: String) -> Clerk.Path.Billing.Statement { .init(contract: contract, statementId: statementId) }
}

extension Clerk.Path.Billing.Statement {
    public func get() async throws(Clerk.Failure) -> Clerk.BillingStatement { try await self.contract.billing.statements.get(statementId: self.statementId) }
}
