import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct ActorToken: Sendable {
        package let contract: ClerkContracts.API
        package let actorTokenId: String
    }
}

extension Clerk.Path {
    public func actorToken(_ actorTokenId: String) -> Clerk.Path.ActorToken { .init(contract: contract, actorTokenId: actorTokenId) }
}

extension Clerk.Path.ActorToken {
    public func revoke() async throws(Clerk.Failure) -> Clerk.ActorToken { try await self.contract.actorTokens.revoke(actorTokenId: self.actorTokenId) }
}
