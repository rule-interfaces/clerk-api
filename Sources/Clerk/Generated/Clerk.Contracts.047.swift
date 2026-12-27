public import Clerk_Types

extension Clerk.Path {
    public struct SignUps: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var signUps: Clerk.Path.SignUps { .init(contract: contract) }
}
