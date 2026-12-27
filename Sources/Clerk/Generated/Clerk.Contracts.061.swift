public import Clerk_Types

extension Clerk.Path {
    public struct Billing: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var billing: Clerk.Path.Billing { .init(contract: contract) }
}
