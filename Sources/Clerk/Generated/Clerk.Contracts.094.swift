public import Clerk_Types

extension Clerk.Path.User {
    public struct Billing: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var billing: Clerk.Path.User.Billing { .init(contract: contract, userId: userId) }
}
