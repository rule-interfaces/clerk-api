public import Clerk_Types

extension Clerk.Path {
    public struct Agents: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var agents: Clerk.Path.Agents { .init(contract: contract) }
}
