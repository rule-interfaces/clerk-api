public import Clerk_Types

extension Clerk.Path.User {
    public struct Passkeys: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var passkeys: Clerk.Path.User.Passkeys { .init(contract: contract, userId: userId) }
}
