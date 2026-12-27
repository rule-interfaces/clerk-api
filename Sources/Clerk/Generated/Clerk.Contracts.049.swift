public import Clerk_Types

extension Clerk.Path.OauthApplications {
    public struct AccessTokens: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.OauthApplications {
    public var accessTokens: Clerk.Path.OauthApplications.AccessTokens { .init(contract: contract) }
}
