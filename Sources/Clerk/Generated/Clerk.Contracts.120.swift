public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Session {
    public struct Tokens: Sendable {
        package let contract: ClerkContracts.API
        package let sessionId: String
    }
}

extension Clerk.Path.Session {
    public var tokens: Clerk.Path.Session.Tokens { .init(contract: contract, sessionId: sessionId) }
}

extension Clerk.Path.Session.Tokens {
    public func create(expiresInSeconds: Int64? = nil) async throws(Clerk.Failure) -> ClerkContracts1.Sessions.Tokens.Reply.CreateSessionIdRequest {
        try await self.contract.sessions.tokens.create(sessionId: self.sessionId, ClerkContracts1.Sessions.Tokens.Request.CreateSessionIdRequest(expiresInSeconds: expiresInSeconds))
    }
}
