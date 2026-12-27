public import Clerk_Types

extension Clerk.Path.Organization {
    public struct Billing: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
    }
}

extension Clerk.Path.Organization {
    public var billing: Clerk.Path.Organization.Billing { .init(contract: contract, organizationId: organizationId) }
}
