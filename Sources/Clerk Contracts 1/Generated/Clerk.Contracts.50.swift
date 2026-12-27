public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Instance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OauthApplicationSettings: OauthApplicationSettings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Clerk.Failure) -> Clerk.OAuthApplicationSettings
            func update(_ request: ClerkContracts1.Instance.OauthApplicationSettings.Request.Update) async throws(Clerk.Failure) -> Clerk.OAuthApplicationSettings
        }
    }
}

extension ClerkContracts1.Instance.OauthApplicationSettings: HTTP.Interface {}

extension ClerkContracts1.Instance.OauthApplicationSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/instance/oauth_application_settings"
    }
}

extension ClerkContracts1.Instance.OauthApplicationSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/instance/oauth_application_settings"
        HTTP.Body.json(ClerkContracts1.Instance.OauthApplicationSettings.Request.Update.self)
    }
}

extension ClerkContracts1.Instance.OauthApplicationSettings {
    public enum Request {}
}

extension ClerkContracts1.Instance.OauthApplicationSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var dynamicOauthClientRegistration: Bool?
        public var dynamicClientAllowedScopes: [String]?
        public var defaultScopes: [String]?
        public var oauthJwtAccessTokens: Bool?
        public var audClaimEnabled: Bool?
        public var audClaimRefreshBackfillEnabled: Bool?
        public var pkceRequired: Bool?
        public var refreshTokenRotationGracePeriod: Int64?
        public var revokeOauthGrantsOnSessionEnd: Bool?
        public var revokeOauthGrantsOnPasswordChange: Bool?
        public var clientIdMetadataDocumentsAdvertised: Bool?
        public var clientIdMetadataDocumentsOnlyAllowPreRegisteredClients: Bool?
        public var clientIdMetadataDocumentsBlockImplicitlyAllowedClients: Bool?

        public init(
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
        ) {
            self.dynamicOauthClientRegistration = dynamicOauthClientRegistration
            self.dynamicClientAllowedScopes = dynamicClientAllowedScopes
            self.defaultScopes = defaultScopes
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
        }
    }
}
