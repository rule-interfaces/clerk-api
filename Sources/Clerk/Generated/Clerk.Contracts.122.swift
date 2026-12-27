public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Session {
    public struct TokensStep: Sendable {
        package let contract: ClerkContracts.API
        package let sessionId: String
        package let templateName: String
    }
}

extension Clerk.Path.Session {
    public func tokens(_ templateName: String) -> Clerk.Path.Session.TokensStep { .init(contract: contract, sessionId: sessionId, templateName: templateName) }
}

extension Clerk.Path.Session.TokensStep {
    public func create(expiresInSeconds: Int64? = nil) async throws(Clerk.Failure) -> ClerkContracts1.Sessions.Tokens.Reply.CreateSessionIdTemplateName {
        try await self.contract.sessions.tokens.create(
            sessionId: self.sessionId,
            templateName: self.templateName,
            ClerkContracts1.Sessions.Tokens.Request.CreateSessionIdTemplateName(expiresInSeconds: expiresInSeconds)
        )
    }
}
