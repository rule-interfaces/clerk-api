public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthApplicationSettings: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.OAuthApplicationSettings.Object
        public var dynamicOauthClientRegistration: Bool
        public var oauthJwtAccessTokens: Bool
        public var audClaimEnabled: Bool
        public var audClaimRefreshBackfillEnabled: Bool
        public var pkceRequired: Bool
        public var refreshTokenRotationGracePeriod: Int64
        public var revokeOauthGrantsOnSessionEnd: Bool
        public var revokeOauthGrantsOnPasswordChange: Bool
        public var clientIdMetadataDocumentsAdvertised: Bool
        public var clientIdMetadataDocumentsOnlyAllowPreRegisteredClients: Bool
        public var clientIdMetadataDocumentsBlockImplicitlyAllowedClients: Bool
        public var dynamicClientAllowedScopes: [String]?
        public var defaultScopes: [String]?

        public init(
            dynamicOauthClientRegistration: Bool,
            oauthJwtAccessTokens: Bool,
            audClaimEnabled: Bool,
            audClaimRefreshBackfillEnabled: Bool,
            pkceRequired: Bool,
            refreshTokenRotationGracePeriod: Int64,
            revokeOauthGrantsOnSessionEnd: Bool,
            revokeOauthGrantsOnPasswordChange: Bool,
            clientIdMetadataDocumentsAdvertised: Bool,
            clientIdMetadataDocumentsOnlyAllowPreRegisteredClients: Bool,
            clientIdMetadataDocumentsBlockImplicitlyAllowedClients: Bool,
            dynamicClientAllowedScopes: [String]? = nil,
            defaultScopes: [String]? = nil
        ) {
            self.dynamicOauthClientRegistration = dynamicOauthClientRegistration
            self.oauthJwtAccessTokens = oauthJwtAccessTokens
            self.audClaimEnabled = audClaimEnabled
            self.audClaimRefreshBackfillEnabled = audClaimRefreshBackfillEnabled
            self.pkceRequired = pkceRequired
            self.refreshTokenRotationGracePeriod = refreshTokenRotationGracePeriod
            self.revokeOauthGrantsOnSessionEnd = revokeOauthGrantsOnSessionEnd
            self.revokeOauthGrantsOnPasswordChange = revokeOauthGrantsOnPasswordChange
            self.clientIdMetadataDocumentsAdvertised = clientIdMetadataDocumentsAdvertised
            self.clientIdMetadataDocumentsOnlyAllowPreRegisteredClients = clientIdMetadataDocumentsOnlyAllowPreRegisteredClients
            self.clientIdMetadataDocumentsBlockImplicitlyAllowedClients = clientIdMetadataDocumentsBlockImplicitlyAllowedClients
            self.dynamicClientAllowedScopes = dynamicClientAllowedScopes
            self.defaultScopes = defaultScopes
            self.object = .oauthApplicationSettings
        }

        private init(
            object: Clerk.OAuthApplicationSettings.Object,
            dynamicOauthClientRegistration: Bool,
            oauthJwtAccessTokens: Bool,
            audClaimEnabled: Bool,
            audClaimRefreshBackfillEnabled: Bool,
            pkceRequired: Bool,
            refreshTokenRotationGracePeriod: Int64,
            revokeOauthGrantsOnSessionEnd: Bool,
            revokeOauthGrantsOnPasswordChange: Bool,
            clientIdMetadataDocumentsAdvertised: Bool,
            clientIdMetadataDocumentsOnlyAllowPreRegisteredClients: Bool,
            clientIdMetadataDocumentsBlockImplicitlyAllowedClients: Bool,
            dynamicClientAllowedScopes: [String]?,
            defaultScopes: [String]?
        ) {
            self.object = object
            self.dynamicOauthClientRegistration = dynamicOauthClientRegistration
            self.oauthJwtAccessTokens = oauthJwtAccessTokens
            self.audClaimEnabled = audClaimEnabled
            self.audClaimRefreshBackfillEnabled = audClaimRefreshBackfillEnabled
            self.pkceRequired = pkceRequired
            self.refreshTokenRotationGracePeriod = refreshTokenRotationGracePeriod
            self.revokeOauthGrantsOnSessionEnd = revokeOauthGrantsOnSessionEnd
            self.revokeOauthGrantsOnPasswordChange = revokeOauthGrantsOnPasswordChange
            self.clientIdMetadataDocumentsAdvertised = clientIdMetadataDocumentsAdvertised
            self.clientIdMetadataDocumentsOnlyAllowPreRegisteredClients = clientIdMetadataDocumentsOnlyAllowPreRegisteredClients
            self.clientIdMetadataDocumentsBlockImplicitlyAllowedClients = clientIdMetadataDocumentsBlockImplicitlyAllowedClients
            self.dynamicClientAllowedScopes = dynamicClientAllowedScopes
            self.defaultScopes = defaultScopes
        }
    }
}

extension Clerk.OAuthApplicationSettings.Object {
    public var description: String { rawValue }
}

extension Clerk.OAuthApplicationSettings {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauthApplicationSettings = "oauth_application_settings"
    }
}
