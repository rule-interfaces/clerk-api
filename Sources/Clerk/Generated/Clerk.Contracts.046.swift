public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct SignInTokens: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var signInTokens: Clerk.Path.SignInTokens { .init(contract: contract) }
}

extension Clerk.Path.SignInTokens {
    public func create(
        userId: String,
        orgId: String? = nil,
        expiresInSeconds: Int64? = nil,
        secondFactorVerification: ClerkContracts2.SignInTokens.Request.Create.SecondFactorVerification? = nil,
        honorLockout: Bool? = nil
    ) async throws(Clerk.Failure) -> Clerk.SignInToken {
        try await self.contract.signInTokens.create(
            ClerkContracts2.SignInTokens.Request.Create(
                userId: userId,
                orgId: orgId,
                expiresInSeconds: expiresInSeconds,
                secondFactorVerification: secondFactorVerification,
                honorLockout: honorLockout
            )
        )
    }
}
