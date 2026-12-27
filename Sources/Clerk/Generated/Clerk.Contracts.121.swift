import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Session {
    public struct Reverification: Sendable {
        package let contract: ClerkContracts.API
        package let sessionId: String
        package let reverificationId: String
    }
}

extension Clerk.Path.Session {
    public func reverification(_ reverificationId: String) -> Clerk.Path.Session.Reverification { .init(contract: contract, sessionId: sessionId, reverificationId: reverificationId) }
}

extension Clerk.Path.Session.Reverification {
    public func get() async throws(Clerk.Failure) -> Clerk.Reverification { try await self.contract.sessions.reverifications.get(sessionId: self.sessionId, reverificationId: self.reverificationId) }
}
