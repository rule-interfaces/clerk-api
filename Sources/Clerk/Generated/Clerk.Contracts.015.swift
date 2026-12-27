public import Clerk_Types

extension Clerk.Path {
    public struct Templates: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var templates: Clerk.Path.Templates { .init(contract: contract) }
}
