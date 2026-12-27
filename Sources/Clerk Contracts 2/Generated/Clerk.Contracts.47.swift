public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2.ApiKeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ClerkContracts2.ApiKeys.Verify.Request.Create) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Verify.Reply.Create
        }
    }
}

extension ClerkContracts2.ApiKeys.Verify: HTTP.Interface {}

extension ClerkContracts2.ApiKeys.Verify.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/api_keys/verify"
        HTTP.Body.json(ClerkContracts2.ApiKeys.Verify.Request.Create.self)
    }
}

extension ClerkContracts2.ApiKeys.Verify {
    public enum Request {}
}

extension ClerkContracts2.ApiKeys.Verify.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var secret: String

        public init(secret: String) {
            self.secret = secret
        }
    }
}

extension ClerkContracts2.ApiKeys.Verify {
    public enum Reply {}
}

extension ClerkContracts2.ApiKeys.Verify.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.ApiKeys.Verify.Reply.Create.Object
        public var id: String
        public var type: String
        public var subject: String
        public var name: String
        public var scopes: [String]
        public var revoked: Bool
        public var expired: Bool
        public var createdAt: Double
        public var updatedAt: Double
        public var description: String?
        public var claims: JSON?
        public var revocationReason: String?
        public var expiration: Double?
        public var createdBy: String?
        public var lastUsedAt: Double?

        public init(
            id: String,
            type: String,
            subject: String,
            name: String,
            scopes: [String],
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            description: String? = nil,
            claims: JSON? = nil,
            revocationReason: String? = nil,
            expiration: Double? = nil,
            createdBy: String? = nil,
            lastUsedAt: Double? = nil
        ) {
            self.id = id
            self.type = type
            self.subject = subject
            self.name = name
            self.scopes = scopes
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.claims = claims
            self.revocationReason = revocationReason
            self.expiration = expiration
            self.createdBy = createdBy
            self.lastUsedAt = lastUsedAt
            self.object = .apiKey
        }

        private init(
            object: ClerkContracts2.ApiKeys.Verify.Reply.Create.Object,
            id: String,
            type: String,
            subject: String,
            name: String,
            scopes: [String],
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            description: String?,
            claims: JSON?,
            revocationReason: String?,
            expiration: Double?,
            createdBy: String?,
            lastUsedAt: Double?
        ) {
            self.object = object
            self.id = id
            self.type = type
            self.subject = subject
            self.name = name
            self.scopes = scopes
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.claims = claims
            self.revocationReason = revocationReason
            self.expiration = expiration
            self.createdBy = createdBy
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension ClerkContracts2.ApiKeys.Verify.Reply.Create.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.ApiKeys.Verify.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}
