public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct ActorTokens: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var actorTokens: Clerk.Path.ActorTokens { .init(contract: contract) }
}

extension Clerk.Path.ActorTokens {
    public func create(
        userId: String,
        actor: ClerkContracts1.ActorTokens.Request.Create.Actor,
        expiresInSeconds: Int64? = nil,
        sessionMaxDurationInSeconds: Int64? = nil
    ) async throws(Clerk.Failure) -> Clerk.ActorToken {
        try await self.contract.actorTokens.create(
            ClerkContracts1.ActorTokens.Request.Create(userId: userId, actor: actor, expiresInSeconds: expiresInSeconds, sessionMaxDurationInSeconds: sessionMaxDurationInSeconds)
        )
    }
}
