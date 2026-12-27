import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User.Billing {
    public struct Subscription: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User.Billing {
    public var subscription: Clerk.Path.User.Billing.Subscription { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.Billing.Subscription {
    public func get() async throws(Clerk.Failure) -> Clerk.CommerceSubscription { try await self.contract.users.billing.subscription.get(userId: self.userId) }
}
