public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Organization.Billing {
    public struct Credits: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
    }
}

extension Clerk.Path.Organization.Billing {
    public var credits: Clerk.Path.Organization.Billing.Credits { .init(contract: contract, organizationId: organizationId) }
}

extension Clerk.Path.Organization.Billing.Credits {
    public func get() async throws(Clerk.Failure) -> Clerk.CommerceCreditBalanceResponse { try await self.contract.organizations.billing.credits.get(organizationId: self.organizationId) }

    public func create(
        amount: Int64,
        action: ClerkContracts1.Organizations.Billing.Credits.Request.Create.Action,
        idempotencyKey: String,
        currency: String? = nil,
        note: String? = nil
    ) async throws(Clerk.Failure) -> Clerk.CommerceCreditLedgerResponse {
        try await self.contract.organizations.billing.credits.create(
            organizationId: self.organizationId,
            ClerkContracts1.Organizations.Billing.Credits.Request.Create(amount: amount, action: action, idempotencyKey: idempotencyKey, currency: currency, note: note)
        )
    }
}
