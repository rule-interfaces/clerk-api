public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2.OauthApplications.AccessTokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: ClerkContracts2.OauthApplications.AccessTokens.Verify.Request.Create
            ) async throws(Clerk.Failure) -> ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create
        }
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify: HTTP.Interface {}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/oauth_applications/access_tokens/verify"
        HTTP.Body.json(ClerkContracts2.OauthApplications.AccessTokens.Verify.Request.Create.self)
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify {
    public enum Request {}
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var accessToken: String?
        public var secret: String?

        public init(accessToken: String? = nil, secret: String? = nil) {
            self.accessToken = accessToken
            self.secret = secret
        }
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify {
    public enum Reply {}
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case clerkIdpOauthAccessToken(ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken)
        indirect case active(ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.Active)
        case other(JSON)
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.Act {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActValue: Hashable, Sendable, JSON.Coded {
        public var sub: String
        public var iss: String?

        public init(sub: String, iss: String? = nil) {
            self.sub = sub
            self.iss = iss
        }
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clerkIdpOauthAccessToken = "clerk_idp_oauth_access_token"
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Act: Hashable, Sendable, JSON.Coded {
        public var sub: String
        public var iss: String?
        public var act: ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.Act.ActValue?

        public init(sub: String, iss: String? = nil, act: ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.Act.ActValue? = nil) {
            self.sub = sub
            self.iss = iss
            self.act = act
        }
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GrantedOrgs: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.Active.ActiveValue {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.Active {
    public enum ActiveValue: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("clerk_idp_oauth_access_token") {
                    return .clerkIdpOauthAccessToken(try ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.coder.parse(json: json))
                }
                if json.isObject && json["active"] == .bool(false) { return .active(try ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.Active.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .clerkIdpOauthAccessToken(let value): try ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.coder.json(value)
                case .active(let value): try ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.Active.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClerkIdpOauthAccessToken: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.Object
        public var id: String
        public var clientId: String
        public var subject: String
        public var scopes: [String]
        public var revoked: Bool
        public var expired: Bool
        public var createdAt: Double
        public var updatedAt: Double
        public var aud: [String]?
        public var act: ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.Act?
        public var orgId: String?
        public var grantedOrgs: [ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.GrantedOrgs]?
        public var revocationReason: String?
        public var expiration: Double?

        public init(
            id: String,
            clientId: String,
            subject: String,
            scopes: [String],
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            aud: [String]? = nil,
            act: ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.Act? = nil,
            orgId: String? = nil,
            grantedOrgs: [ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.GrantedOrgs]? = nil,
            revocationReason: String? = nil,
            expiration: Double? = nil
        ) {
            self.id = id
            self.clientId = clientId
            self.subject = subject
            self.scopes = scopes
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.aud = aud
            self.act = act
            self.orgId = orgId
            self.grantedOrgs = grantedOrgs
            self.revocationReason = revocationReason
            self.expiration = expiration
            self.object = .clerkIdpOauthAccessToken
        }

        private init(
            object: ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.Object,
            id: String,
            clientId: String,
            subject: String,
            scopes: [String],
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            aud: [String]?,
            act: ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.Act?,
            orgId: String?,
            grantedOrgs: [ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.GrantedOrgs]?,
            revocationReason: String?,
            expiration: Double?
        ) {
            self.object = object
            self.id = id
            self.clientId = clientId
            self.subject = subject
            self.scopes = scopes
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.aud = aud
            self.act = act
            self.orgId = orgId
            self.grantedOrgs = grantedOrgs
            self.revocationReason = revocationReason
            self.expiration = expiration
        }
    }
}

extension ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Active: Hashable, Sendable, JSON.Coded {
        public let active: ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.Active.ActiveValue

        public init() {
            self.active = .`false`
        }

        private init(active: ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.Active.ActiveValue) {
            self.active = active
        }
    }
}
