public import Clerk_Types

extension Clerk.Path.Logs {
    public struct Groups: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Logs {
    public var groups: Clerk.Path.Logs.Groups { .init(contract: contract) }
}
