public import Clerk_Types

extension Clerk.Path.User {
    public struct OauthAccessTokens: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var oauthAccessTokens: Clerk.Path.User.OauthAccessTokens { .init(contract: contract, userId: userId) }
}
