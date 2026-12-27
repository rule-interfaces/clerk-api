public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthApplicationWithSecret: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.OAuthApplicationWithSecret.Object
        public var id: String
        public var instanceId: String
        public var name: String
        public var clientId: String
        public var dynamicallyRegistered: Bool
        public var clientIdMetadataDocument: Bool
        public var consentScreenEnabled: Bool
        public var pkceRequired: Bool
        public var tokenExchangeEnabled: Bool
        public var deviceAuthorizationGrantEnabled: Bool
        public var `public`: Bool
        public var scopes: String
        public var redirectUris: [String]
        public var callbackUrl: String
        public var authorizeUrl: String
        public var tokenFetchUrl: String
        public var userInfoUrl: String
        public var discoveryUrl: String
        public var tokenIntrospectionUrl: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var clientUri: String?
        public var clientImageUrl: String?
        public var clientIdMetadataDocumentDetails: Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails?
        public var audienceUri: String?
        public var clientSecret: String?

        public init(
            id: String,
            instanceId: String,
            name: String,
            clientId: String,
            dynamicallyRegistered: Bool,
            clientIdMetadataDocument: Bool,
            consentScreenEnabled: Bool,
            pkceRequired: Bool,
            tokenExchangeEnabled: Bool,
            deviceAuthorizationGrantEnabled: Bool,
            public: Bool,
            scopes: String,
            redirectUris: [String],
            callbackUrl: String,
            authorizeUrl: String,
            tokenFetchUrl: String,
            userInfoUrl: String,
            discoveryUrl: String,
            tokenIntrospectionUrl: String,
            createdAt: Int64,
            updatedAt: Int64,
            clientUri: String? = nil,
            clientImageUrl: String? = nil,
            clientIdMetadataDocumentDetails: Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails? = nil,
            audienceUri: String? = nil,
            clientSecret: String? = nil
        ) {
            self.id = id
            self.instanceId = instanceId
            self.name = name
            self.clientId = clientId
            self.dynamicallyRegistered = dynamicallyRegistered
            self.clientIdMetadataDocument = clientIdMetadataDocument
            self.consentScreenEnabled = consentScreenEnabled
            self.pkceRequired = pkceRequired
            self.tokenExchangeEnabled = tokenExchangeEnabled
            self.deviceAuthorizationGrantEnabled = deviceAuthorizationGrantEnabled
            self.`public` = `public`
            self.scopes = scopes
            self.redirectUris = redirectUris
            self.callbackUrl = callbackUrl
            self.authorizeUrl = authorizeUrl
            self.tokenFetchUrl = tokenFetchUrl
            self.userInfoUrl = userInfoUrl
            self.discoveryUrl = discoveryUrl
            self.tokenIntrospectionUrl = tokenIntrospectionUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.clientUri = clientUri
            self.clientImageUrl = clientImageUrl
            self.clientIdMetadataDocumentDetails = clientIdMetadataDocumentDetails
            self.audienceUri = audienceUri
            self.clientSecret = clientSecret
            self.object = .oauthApplication
        }

        private init(
            object: Clerk.OAuthApplicationWithSecret.Object,
            id: String,
            instanceId: String,
            name: String,
            clientId: String,
            dynamicallyRegistered: Bool,
            clientIdMetadataDocument: Bool,
            consentScreenEnabled: Bool,
            pkceRequired: Bool,
            tokenExchangeEnabled: Bool,
            deviceAuthorizationGrantEnabled: Bool,
            public: Bool,
            scopes: String,
            redirectUris: [String],
            callbackUrl: String,
            authorizeUrl: String,
            tokenFetchUrl: String,
            userInfoUrl: String,
            discoveryUrl: String,
            tokenIntrospectionUrl: String,
            createdAt: Int64,
            updatedAt: Int64,
            clientUri: String?,
            clientImageUrl: String?,
            clientIdMetadataDocumentDetails: Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails?,
            audienceUri: String?,
            clientSecret: String?
        ) {
            self.object = object
            self.id = id
            self.instanceId = instanceId
            self.name = name
            self.clientId = clientId
            self.dynamicallyRegistered = dynamicallyRegistered
            self.clientIdMetadataDocument = clientIdMetadataDocument
            self.consentScreenEnabled = consentScreenEnabled
            self.pkceRequired = pkceRequired
            self.tokenExchangeEnabled = tokenExchangeEnabled
            self.deviceAuthorizationGrantEnabled = deviceAuthorizationGrantEnabled
            self.`public` = `public`
            self.scopes = scopes
            self.redirectUris = redirectUris
            self.callbackUrl = callbackUrl
            self.authorizeUrl = authorizeUrl
            self.tokenFetchUrl = tokenFetchUrl
            self.userInfoUrl = userInfoUrl
            self.discoveryUrl = discoveryUrl
            self.tokenIntrospectionUrl = tokenIntrospectionUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.clientUri = clientUri
            self.clientImageUrl = clientImageUrl
            self.clientIdMetadataDocumentDetails = clientIdMetadataDocumentDetails
            self.audienceUri = audienceUri
            self.clientSecret = clientSecret
        }
    }
}

extension Clerk.OAuthApplicationWithSecret.Object {
    public var description: String { rawValue }
}

extension Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "explicitly_allowed": .explicitlyAllowed
            case "implicitly_allowed": .implicitlyAllowed
            case "blocked": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .explicitlyAllowed: "explicitly_allowed"
        case .implicitlyAllowed: "implicitly_allowed"
        case .blocked: "blocked"
        case .other(let value): value
        }
    }
}

extension Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails.MetadataStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "error": .error
            case "metadata_unavailable": .metadataUnavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .error: "error"
        case .metadataUnavailable: "metadata_unavailable"
        case .other(let value): value
        }
    }
}

extension Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case explicitlyAllowed
        case implicitlyAllowed
        case blocked
        case other(String)
    }
}

extension Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails {
    public enum MetadataStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case error
        case metadataUnavailable
        case other(String)
    }
}

extension Clerk.OAuthApplicationWithSecret {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauthApplication = "oauth_application"
    }
}

extension Clerk.OAuthApplicationWithSecret {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientIdMetadataDocumentDetails: Hashable, Sendable, JSON.Coded {
        public var preRegistered: Bool
        public var status: Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails.Status
        public var metadataStatus: Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails.MetadataStatus
        public var metadataFetchedAt: Int64?
        public var metadataError: String?

        public init(
            preRegistered: Bool,
            status: Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails.Status,
            metadataStatus: Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails.MetadataStatus,
            metadataFetchedAt: Int64? = nil,
            metadataError: String? = nil
        ) {
            self.preRegistered = preRegistered
            self.status = status
            self.metadataStatus = metadataStatus
            self.metadataFetchedAt = metadataFetchedAt
            self.metadataError = metadataError
        }
    }
}
