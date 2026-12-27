public import Clerk_Types

extension Clerk.Path {
    public struct Webhooks: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var webhooks: Clerk.Path.Webhooks { .init(contract: contract) }
}
