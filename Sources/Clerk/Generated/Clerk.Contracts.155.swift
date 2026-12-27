import Clerk_Contracts_2
public import Clerk_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Clerk.Path.OauthApplication {
    public struct Logo: Sendable {
        package let contract: ClerkContracts.API
        package let oauthApplicationId: String
    }
}

extension Clerk.Path.OauthApplication {
    public var logo: Clerk.Path.OauthApplication.Logo { .init(contract: contract, oauthApplicationId: oauthApplicationId) }
}

extension Clerk.Path.OauthApplication.Logo {
    public func replace(file: HTTP.Body.Multipart.File, uploaderUserId: String? = nil) async throws(Clerk.Failure) -> Clerk.OAuthApplication {
        try await self.contract.oauthApplications.logo.replace(
            oauthApplicationId: self.oauthApplicationId,
            ClerkContracts2.OauthApplications.Logo.Request.Replace(file: file, uploaderUserId: uploaderUserId)
        )
    }
}
