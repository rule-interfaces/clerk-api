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

extension ClerkContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OauthAccessTokens: OauthAccessTokens.Interface, Sendable {
        public protocol Interface {
            func list(
                userId: String,
                provider: String,
                _ query: ClerkContracts1.Users.OauthAccessTokens.Request.ListQuery
            ) async throws(Clerk.Failure) -> [ClerkContracts1.Users.OauthAccessTokens.Reply.List]
        }
    }
}

extension ClerkContracts1.Users.OauthAccessTokens: HTTP.Interface {}

extension ClerkContracts1.Users.OauthAccessTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "oauth_access_tokens"
        \.provider
        HTTP.Query.form(ClerkContracts1.Users.OauthAccessTokens.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Users.OauthAccessTokens {
    public enum Request {}
}

extension ClerkContracts1.Users.OauthAccessTokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var paginated: Bool?
        public var limit: Int64?
        public var offset: Int64?

        public init(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.paginated = paginated
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ClerkContracts1.Users.OauthAccessTokens {
    public enum Reply {}
}

extension ClerkContracts1.Users.OauthAccessTokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts1.Users.OauthAccessTokens.Reply.List.Object
        public var externalAccountId: String
        public var providerUserId: String
        public var token: String
        public var provider: String
        public var publicMetadata: JSON
        public var expiresAt: Int64?
        public var label: String?
        public var scopes: [String]?
        public var idToken: String?
        public var tokenSecret: String?

        public init(
            externalAccountId: String,
            providerUserId: String,
            token: String,
            provider: String,
            publicMetadata: JSON,
            expiresAt: Int64? = nil,
            label: String? = nil,
            scopes: [String]? = nil,
            idToken: String? = nil,
            tokenSecret: String? = nil
        ) {
            self.externalAccountId = externalAccountId
            self.providerUserId = providerUserId
            self.token = token
            self.provider = provider
            self.publicMetadata = publicMetadata
            self.expiresAt = expiresAt
            self.label = label
            self.scopes = scopes
            self.idToken = idToken
            self.tokenSecret = tokenSecret
            self.object = .oauthAccessToken
        }

        private init(
            object: ClerkContracts1.Users.OauthAccessTokens.Reply.List.Object,
            externalAccountId: String,
            providerUserId: String,
            token: String,
            provider: String,
            publicMetadata: JSON,
            expiresAt: Int64?,
            label: String?,
            scopes: [String]?,
            idToken: String?,
            tokenSecret: String?
        ) {
            self.object = object
            self.externalAccountId = externalAccountId
            self.providerUserId = providerUserId
            self.token = token
            self.provider = provider
            self.publicMetadata = publicMetadata
            self.expiresAt = expiresAt
            self.label = label
            self.scopes = scopes
            self.idToken = idToken
            self.tokenSecret = tokenSecret
        }
    }
}

extension ClerkContracts1.Users.OauthAccessTokens.Reply.List.Object {
    public var description: String { rawValue }
}

extension ClerkContracts1.Users.OauthAccessTokens.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauthAccessToken = "oauth_access_token"
    }
}
