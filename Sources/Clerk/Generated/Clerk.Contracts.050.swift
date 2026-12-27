public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.OauthApplications.AccessTokens {
    public struct Verify: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.OauthApplications.AccessTokens {
    public var verify: Clerk.Path.OauthApplications.AccessTokens.Verify { .init(contract: contract) }
}

extension Clerk.Path.OauthApplications.AccessTokens.Verify {
    public func create(accessToken: String? = nil, secret: String? = nil) async throws(Clerk.Failure) -> ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create {
        try await self.contract.oauthApplications.accessTokens.verify.create(ClerkContracts2.OauthApplications.AccessTokens.Verify.Request.Create(accessToken: accessToken, secret: secret))
    }
}
