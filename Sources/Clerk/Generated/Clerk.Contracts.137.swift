import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Organization.Billing {
    public struct Subscription: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
    }
}

extension Clerk.Path.Organization.Billing {
    public var subscription: Clerk.Path.Organization.Billing.Subscription { .init(contract: contract, organizationId: organizationId) }
}

extension Clerk.Path.Organization.Billing.Subscription {
    public func get() async throws(Clerk.Failure) -> Clerk.CommerceSubscription { try await self.contract.organizations.billing.subscription.get(organizationId: self.organizationId) }
}
