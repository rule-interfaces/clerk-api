public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct OauthAccessTokensStep: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
        package let provider: String
    }
}

extension Clerk.Path.User {
    public func oauthAccessTokens(_ provider: String) -> Clerk.Path.User.OauthAccessTokensStep { .init(contract: contract, userId: userId, provider: provider) }
}

extension Clerk.Path.User.OauthAccessTokensStep {
    public func list(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> [ClerkContracts1.Users.OauthAccessTokens.Reply.List] {
        try await self.contract.users.oauthAccessTokens.list(
            userId: self.userId,
            provider: self.provider,
            ClerkContracts1.Users.OauthAccessTokens.Request.ListQuery(paginated: paginated, limit: limit, offset: offset)
        )
    }
}
