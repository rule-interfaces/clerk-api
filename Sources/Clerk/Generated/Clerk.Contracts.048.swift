import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct OauthApplications: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var oauthApplications: Clerk.Path.OauthApplications { .init(contract: contract) }
}

extension Clerk.Path.OauthApplications {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        orderBy: String? = nil,
        nameQuery: String? = nil,
        clientIdMetadataDocument: Bool? = nil
    ) async throws(Clerk.Failure) -> Clerk.OAuthApplications {
        try await self.contract.oauthApplications.list(
            ClerkContracts2.OauthApplications.Request.ListQuery(limit: limit, offset: offset, orderBy: orderBy, nameQuery: nameQuery, clientIdMetadataDocument: clientIdMetadataDocument)
        )
    }

    public func create(
        name: String? = nil,
        clientIdMetadataDocumentUrl: String? = nil,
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
    ) async throws(Clerk.Failure) -> Clerk.OAuthApplicationWithSecret {
        try await self.contract.oauthApplications.create(
            ClerkContracts2.OauthApplications.Request.Create(
                name: name,
                clientIdMetadataDocumentUrl: clientIdMetadataDocumentUrl,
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
}
