public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User.Billing {
    public struct Credits: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User.Billing {
    public var credits: Clerk.Path.User.Billing.Credits { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.Billing.Credits {
    public func get() async throws(Clerk.Failure) -> Clerk.CommerceCreditBalanceResponse { try await self.contract.users.billing.credits.get(userId: self.userId) }

    public func create(
        amount: Int64,
        action: ClerkContracts1.Users.Billing.Credits.Request.Create.Action,
        idempotencyKey: String,
        currency: String? = nil,
        note: String? = nil
    ) async throws(Clerk.Failure) -> Clerk.CommerceCreditLedgerResponse {
        try await self.contract.users.billing.credits.create(
            userId: self.userId,
            ClerkContracts1.Users.Billing.Credits.Request.Create(amount: amount, action: action, idempotencyKey: idempotencyKey, currency: currency, note: note)
        )
    }
}
