public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OauthApplications: OauthApplications.Interface, Sendable {
        public protocol Interface {
            var logo: ClerkContracts2.OauthApplications.Logo { get }
            var accessTokens: ClerkContracts2.OauthApplications.AccessTokens { get }
            func list(_ query: ClerkContracts2.OauthApplications.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.OAuthApplications
            func create(_ request: ClerkContracts2.OauthApplications.Request.Create) async throws(Clerk.Failure) -> Clerk.OAuthApplicationWithSecret
            func get(oauthApplicationId: String) async throws(Clerk.Failure) -> Clerk.OAuthApplication
            func update(oauthApplicationId: String, _ request: ClerkContracts2.OauthApplications.Request.Update) async throws(Clerk.Failure) -> Clerk.OAuthApplication
            func delete(oauthApplicationId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
            func rotateSecret(oauthApplicationId: String) async throws(Clerk.Failure) -> Clerk.OAuthApplicationWithSecret
            func revokeToken(oauthApplicationId: String, _ request: ClerkContracts2.OauthApplications.Request.RevokeToken) async throws(Clerk.Failure)
        }
    }
}

extension ClerkContracts2.OauthApplications: HTTP.Interface {}

extension ClerkContracts2.OauthApplications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/oauth_applications"
        HTTP.Query.form(ClerkContracts2.OauthApplications.Request.ListQuery.self)
    }
}

extension ClerkContracts2.OauthApplications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/oauth_applications"
        HTTP.Body.json(ClerkContracts2.OauthApplications.Request.Create.self)
    }
}

extension ClerkContracts2.OauthApplications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/oauth_applications"
        \.oauthApplicationId
    }
}

extension ClerkContracts2.OauthApplications.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/oauth_applications"
        \.oauthApplicationId
        HTTP.Body.json(ClerkContracts2.OauthApplications.Request.Update.self)
    }
}

extension ClerkContracts2.OauthApplications.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/oauth_applications"
        \.oauthApplicationId
    }
}

extension ClerkContracts2.OauthApplications.RotateSecret: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/oauth_applications"
        \.oauthApplicationId
        "rotate_secret"
    }
}

extension ClerkContracts2.OauthApplications.RevokeToken: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/oauth_applications"
        \.oauthApplicationId
        "revoke_token"
        HTTP.Body.json(ClerkContracts2.OauthApplications.Request.RevokeToken.self)
    }
}

extension ClerkContracts2.OauthApplications {
    public enum Request {}
}

extension ClerkContracts2.OauthApplications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var orderBy: String?
        public var nameQuery: String?
        public var clientIdMetadataDocument: Bool?

        public init(limit: Int64? = nil, offset: Int64? = nil, orderBy: String? = nil, nameQuery: String? = nil, clientIdMetadataDocument: Bool? = nil) {
            self.limit = limit
            self.offset = offset
            self.orderBy = orderBy
            self.nameQuery = nameQuery
            self.clientIdMetadataDocument = clientIdMetadataDocument
        }
    }
}

extension ClerkContracts2.OauthApplications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var clientIdMetadataDocumentUrl: String?
        public var redirectUris: [String]?
        public var callbackUrl: String?
        public var scopes: String?
        public var consentScreenEnabled: Bool?
        public var pkceRequired: Bool?
        public var audienceUri: String?
        public var tokenExchangeEnabled: Bool?
        public var adoptAudienceResource: Bool?
        public var deviceAuthorizationGrantEnabled: Bool?
        public var `public`: Bool?

        public init(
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
        ) {
            self.name = name
            self.clientIdMetadataDocumentUrl = clientIdMetadataDocumentUrl
            self.redirectUris = redirectUris
            self.callbackUrl = callbackUrl
            self.scopes = scopes
            self.consentScreenEnabled = consentScreenEnabled
            self.pkceRequired = pkceRequired
            self.audienceUri = audienceUri
            self.tokenExchangeEnabled = tokenExchangeEnabled
            self.adoptAudienceResource = adoptAudienceResource
            self.deviceAuthorizationGrantEnabled = deviceAuthorizationGrantEnabled
            self.`public` = `public`
        }
    }
}

extension ClerkContracts2.OauthApplications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var redirectUris: [String]?
        public var callbackUrl: String?
        public var scopes: String?
        public var consentScreenEnabled: Bool?
        public var pkceRequired: Bool?
        public var audienceUri: String?
        public var tokenExchangeEnabled: Bool?
        public var adoptAudienceResource: Bool?
        public var deviceAuthorizationGrantEnabled: Bool?
        public var `public`: Bool?

        public init(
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
        ) {
            self.name = name
            self.redirectUris = redirectUris
            self.callbackUrl = callbackUrl
            self.scopes = scopes
            self.consentScreenEnabled = consentScreenEnabled
            self.pkceRequired = pkceRequired
            self.audienceUri = audienceUri
            self.tokenExchangeEnabled = tokenExchangeEnabled
            self.adoptAudienceResource = adoptAudienceResource
            self.deviceAuthorizationGrantEnabled = deviceAuthorizationGrantEnabled
            self.`public` = `public`
        }
    }
}

extension ClerkContracts2.OauthApplications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokeToken: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
