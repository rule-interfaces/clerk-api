public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct M2mToken: Sendable {
        package let contract: ClerkContracts.API
        package let m2mTokenId: String
    }
}

extension Clerk.Path {
    public func m2mToken(_ m2mTokenId: String) -> Clerk.Path.M2mToken { .init(contract: contract, m2mTokenId: m2mTokenId) }
}

extension Clerk.Path.M2mToken {
    public func revoke(revocationReason: String? = nil) async throws(Clerk.Failure) -> ClerkContracts2.M2mTokens.Reply.Revoke {
        try await self.contract.m2mTokens.revoke(m2mTokenId: self.m2mTokenId, ClerkContracts2.M2mTokens.Request.Revoke(revocationReason: revocationReason))
    }
}
