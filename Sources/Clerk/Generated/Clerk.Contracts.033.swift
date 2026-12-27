import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Instance {
    public struct OauthApplicationSettings: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Instance {
    public var oauthApplicationSettings: Clerk.Path.Instance.OauthApplicationSettings { .init(contract: contract) }
}

extension Clerk.Path.Instance.OauthApplicationSettings {
    public func get() async throws(Clerk.Failure) -> Clerk.OAuthApplicationSettings { try await self.contract.instance.oauthApplicationSettings.get() }

    public func update(
        dynamicOauthClientRegistration: Bool? = nil,
        dynamicClientAllowedScopes: [String]? = nil,
        defaultScopes: [String]? = nil,
        oauthJwtAccessTokens: Bool? = nil,
        audClaimEnabled: Bool? = nil,
        audClaimRefreshBackfillEnabled: Bool? = nil,
        pkceRequired: Bool? = nil,
        refreshTokenRotationGracePeriod: Int64? = nil,
        revokeOauthGrantsOnSessionEnd: Bool? = nil,
        revokeOauthGrantsOnPasswordChange: Bool? = nil,
        clientIdMetadataDocumentsAdvertised: Bool? = nil,
        clientIdMetadataDocumentsOnlyAllowPreRegisteredClients: Bool? = nil,
        clientIdMetadataDocumentsBlockImplicitlyAllowedClients: Bool? = nil
    ) async throws(Clerk.Failure) -> Clerk.OAuthApplicationSettings {
        try await self.contract.instance.oauthApplicationSettings.update(
            ClerkContracts1.Instance.OauthApplicationSettings.Request.Update(
                dynamicOauthClientRegistration: dynamicOauthClientRegistration,
                dynamicClientAllowedScopes: dynamicClientAllowedScopes,
                defaultScopes: defaultScopes,
                oauthJwtAccessTokens: oauthJwtAccessTokens,
                audClaimEnabled: audClaimEnabled,
                audClaimRefreshBackfillEnabled: audClaimRefreshBackfillEnabled,
                pkceRequired: pkceRequired,
                refreshTokenRotationGracePeriod: refreshTokenRotationGracePeriod,
                revokeOauthGrantsOnSessionEnd: revokeOauthGrantsOnSessionEnd,
                revokeOauthGrantsOnPasswordChange: revokeOauthGrantsOnPasswordChange,
                clientIdMetadataDocumentsAdvertised: clientIdMetadataDocumentsAdvertised,
                clientIdMetadataDocumentsOnlyAllowPreRegisteredClients: clientIdMetadataDocumentsOnlyAllowPreRegisteredClients,
                clientIdMetadataDocumentsBlockImplicitlyAllowedClients: clientIdMetadataDocumentsBlockImplicitlyAllowedClients
            )
        )
    }
}
