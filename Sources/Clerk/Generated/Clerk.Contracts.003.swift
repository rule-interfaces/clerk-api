public import Clerk_Types

extension Clerk.Path {
    public struct Public: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var `public`: Clerk.Path.Public { .init(contract: contract) }
}
