public import Clerk_Types

extension Clerk.Path.User {
    public struct ExternalAccounts: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var externalAccounts: Clerk.Path.User.ExternalAccounts { .init(contract: contract, userId: userId) }
}
