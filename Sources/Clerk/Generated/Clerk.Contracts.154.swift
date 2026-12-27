import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct OauthApplication: Sendable {
        package let contract: ClerkContracts.API
        package let oauthApplicationId: String
    }
}

extension Clerk.Path {
    public func oauthApplication(_ oauthApplicationId: String) -> Clerk.Path.OauthApplication { .init(contract: contract, oauthApplicationId: oauthApplicationId) }
}

extension Clerk.Path.OauthApplication {
    public func get() async throws(Clerk.Failure) -> Clerk.OAuthApplication { try await self.contract.oauthApplications.get(oauthApplicationId: self.oauthApplicationId) }

    public func update(
        name: String? = nil,
        redirectUris: [String]? = nil,
        callbackUrl: String? = nil,
        scopes: String? = nil,
        consentScreenEnabled: Bool? = nil,
        pkceRequired: Bool? = nil,
        audienceUri: String? = nil,
        tokenExchangeEnabled: Bool? = nil,
        adoptAudienceResource: Bool? = nil,
        deviceAuthorizationGrantEnabled: Bool? = nil,
        public: Bool? = nil
    ) async throws(Clerk.Failure) -> Clerk.OAuthApplication {
        try await self.contract.oauthApplications.update(
            oauthApplicationId: self.oauthApplicationId,
            ClerkContracts2.OauthApplications.Request.Update(
                name: name,
                redirectUris: redirectUris,
                callbackUrl: callbackUrl,
                scopes: scopes,
                consentScreenEnabled: consentScreenEnabled,
                pkceRequired: pkceRequired,
                audienceUri: audienceUri,
                tokenExchangeEnabled: tokenExchangeEnabled,
                adoptAudienceResource: adoptAudienceResource,
                deviceAuthorizationGrantEnabled: deviceAuthorizationGrantEnabled,
                public: `public`
            )
        )
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.oauthApplications.delete(oauthApplicationId: self.oauthApplicationId) }

    public func rotateSecret() async throws(Clerk.Failure) -> Clerk.OAuthApplicationWithSecret { try await self.contract.oauthApplications.rotateSecret(oauthApplicationId: self.oauthApplicationId) }

    public func revokeToken(token: String) async throws(Clerk.Failure) {
        try await self.contract.oauthApplications.revokeToken(oauthApplicationId: self.oauthApplicationId, ClerkContracts2.OauthApplications.Request.RevokeToken(token: token))
    }
}
