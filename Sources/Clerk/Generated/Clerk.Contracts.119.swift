public import Clerk_Types

extension Clerk.Path.Session {
    public struct Reverifications: Sendable {
        package let contract: ClerkContracts.API
        package let sessionId: String
    }
}

extension Clerk.Path.Session {
    public var reverifications: Clerk.Path.Session.Reverifications { .init(contract: contract, sessionId: sessionId) }
}
