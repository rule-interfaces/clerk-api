public import Clerk_Types

extension Clerk.Path.User {
    public struct Password: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var password: Clerk.Path.User.Password { .init(contract: contract, userId: userId) }
}
