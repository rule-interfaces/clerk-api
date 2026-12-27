public import Clerk_Types

extension Clerk.Path {
    public struct BetaFeatures: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var betaFeatures: Clerk.Path.BetaFeatures { .init(contract: contract) }
}
