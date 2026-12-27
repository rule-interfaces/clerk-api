import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct SignInToken: Sendable {
        package let contract: ClerkContracts.API
        package let signInTokenId: String
    }
}

extension Clerk.Path {
    public func signInToken(_ signInTokenId: String) -> Clerk.Path.SignInToken { .init(contract: contract, signInTokenId: signInTokenId) }
}

extension Clerk.Path.SignInToken {
    public func revoke() async throws(Clerk.Failure) -> Clerk.SignInToken { try await self.contract.signInTokens.revoke(signInTokenId: self.signInTokenId) }
}
