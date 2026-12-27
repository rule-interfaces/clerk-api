import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct SigningKey: Sendable {
        package let contract: ClerkContracts.API
        package let signingKeyId: String
    }
}

extension Clerk.Path {
    public func signingKey(_ signingKeyId: String) -> Clerk.Path.SigningKey { .init(contract: contract, signingKeyId: signingKeyId) }
}

extension Clerk.Path.SigningKey {
    public func promote() async throws(Clerk.Failure) -> Clerk.SigningKey { try await self.contract.signingKeys.promote(signingKeyId: self.signingKeyId) }

    public func rollback() async throws(Clerk.Failure) -> Clerk.SigningKey { try await self.contract.signingKeys.rollback(signingKeyId: self.signingKeyId) }

    public func revoke() async throws(Clerk.Failure) -> Clerk.SigningKey { try await self.contract.signingKeys.revoke(signingKeyId: self.signingKeyId) }
}
