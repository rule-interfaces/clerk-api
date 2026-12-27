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
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            var secret: ClerkContracts2.ApiKeys.Secret { get }
            var verify: ClerkContracts2.ApiKeys.Verify { get }
            func list(_ query: ClerkContracts2.ApiKeys.Request.ListQuery) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Reply.List
            func create(_ request: ClerkContracts2.ApiKeys.Request.Create) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Reply.Create
            func get(apiKeyId: String) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Reply.Get
            func update(apiKeyId: String, _ request: ClerkContracts2.ApiKeys.Request.Update) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Reply.Update
            func delete(apiKeyId: String) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Reply.Delete
            func revoke(apiKeyId: String, _ request: ClerkContracts2.ApiKeys.Request.Revoke) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Reply.Revoke
        }
    }
}

extension ClerkContracts2.ApiKeys: HTTP.Interface {}

extension ClerkContracts2.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/api_keys"
        HTTP.Query.form(ClerkContracts2.ApiKeys.Request.ListQuery.self)
    }
}

extension ClerkContracts2.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/api_keys"
        HTTP.Body.json(ClerkContracts2.ApiKeys.Request.Create.self)
    }
}

extension ClerkContracts2.ApiKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/api_keys"
        \.apiKeyId
    }
}

extension ClerkContracts2.ApiKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/api_keys"
        \.apiKeyId
        HTTP.Body.json(ClerkContracts2.ApiKeys.Request.Update.self)
    }
}

extension ClerkContracts2.ApiKeys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/api_keys"
        \.apiKeyId
    }
}

extension ClerkContracts2.ApiKeys.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/api_keys"
        \.apiKeyId
        "revoke"
        HTTP.Body.json(ClerkContracts2.ApiKeys.Request.Revoke.self)
    }
}

extension ClerkContracts2.ApiKeys {
    public enum Request {}
}

extension ClerkContracts2.ApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var subject: String
        public var type: String?
        public var includeInvalid: ClerkContracts2.ApiKeys.Request.ListQuery.IncludeInvalid?
        public var limit: Double?
        public var offset: Double?
        public var query: String?

        public init(
            subject: String,
            type: String? = nil,
            includeInvalid: ClerkContracts2.ApiKeys.Request.ListQuery.IncludeInvalid? = nil,
            limit: Double? = nil,
            offset: Double? = nil,
            query: String? = nil
        ) {
            self.subject = subject
            self.type = type
            self.includeInvalid = includeInvalid
            self.limit = limit
            self.offset = offset
            self.query = query
        }
    }
}

extension ClerkContracts2.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var subject: String
        public var type: String?
        public var description: String?
        public var claims: JSON?
        public var scopes: [String]?
        public var createdBy: String?
        public var secondsUntilExpiration: Double?

        public init(
            name: String,
            subject: String,
            type: String? = nil,
            description: String? = nil,
            claims: JSON? = nil,
            scopes: [String]? = nil,
            createdBy: String? = nil,
            secondsUntilExpiration: Double? = nil
        ) {
            self.name = name
            self.subject = subject
            self.type = type
            self.description = description
            self.claims = claims
            self.scopes = scopes
            self.createdBy = createdBy
            self.secondsUntilExpiration = secondsUntilExpiration
        }
    }
}

extension ClerkContracts2.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var claims: JSON?
        public var scopes: [String]?
        public var description: String?
        public var subject: String?
        public var secondsUntilExpiration: Double?

        public init(claims: JSON? = nil, scopes: [String]? = nil, description: String? = nil, subject: String? = nil, secondsUntilExpiration: Double? = nil) {
            self.claims = claims
            self.scopes = scopes
            self.description = description
            self.subject = subject
            self.secondsUntilExpiration = secondsUntilExpiration
        }
    }
}

extension ClerkContracts2.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var revocationReason: String?

        public init(revocationReason: String? = nil) {
            self.revocationReason = revocationReason
        }
    }
}

extension ClerkContracts2.ApiKeys {
    public enum Reply {}
}

extension ClerkContracts2.ApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [ClerkContracts2.ApiKeys.Reply.List.Data]
        public var totalCount: Double

        public init(data: [ClerkContracts2.ApiKeys.Reply.List.Data], totalCount: Double) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension ClerkContracts2.ApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.ApiKeys.Reply.Create.Object
        public var id: String
        public var type: String
        public var subject: String
        public var name: String
        public var scopes: [String]
        public var secret: String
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
            secret: String,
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
            self.secret = secret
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
            object: ClerkContracts2.ApiKeys.Reply.Create.Object,
            id: String,
            type: String,
            subject: String,
            name: String,
            scopes: [String],
            secret: String,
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
            self.secret = secret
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

extension ClerkContracts2.ApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.ApiKeys.Reply.Get.Object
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
            object: ClerkContracts2.ApiKeys.Reply.Get.Object,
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

extension ClerkContracts2.ApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.ApiKeys.Reply.Update.Object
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
            object: ClerkContracts2.ApiKeys.Reply.Update.Object,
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

extension ClerkContracts2.ApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: ClerkContracts2.ApiKeys.Reply.Delete.Object
        public let deleted: ClerkContracts2.ApiKeys.Reply.Delete.Deleted

        public init(id: String) {
            self.id = id
            self.object = .apiKey
            self.deleted = .`true`
        }

        private init(id: String, object: ClerkContracts2.ApiKeys.Reply.Delete.Object, deleted: ClerkContracts2.ApiKeys.Reply.Delete.Deleted) {
            self.id = id
            self.object = object
            self.deleted = deleted
        }
    }
}

extension ClerkContracts2.ApiKeys.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.ApiKeys.Reply.Revoke.Object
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
            object: ClerkContracts2.ApiKeys.Reply.Revoke.Object,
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

extension ClerkContracts2.ApiKeys.Request.ListQuery.IncludeInvalid {
    public var description: String { rawValue }
}

extension ClerkContracts2.ApiKeys.Request.ListQuery {
    public enum IncludeInvalid: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension ClerkContracts2.ApiKeys.Reply.List.Data.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.ApiKeys.Reply.List.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension ClerkContracts2.ApiKeys.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.ApiKeys.Reply.List.Data.Object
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
            object: ClerkContracts2.ApiKeys.Reply.List.Data.Object,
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

extension ClerkContracts2.ApiKeys.Reply.Create.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.ApiKeys.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension ClerkContracts2.ApiKeys.Reply.Get.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.ApiKeys.Reply.Get {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension ClerkContracts2.ApiKeys.Reply.Update.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.ApiKeys.Reply.Update {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension ClerkContracts2.ApiKeys.Reply.Delete.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.ApiKeys.Reply.Delete.Deleted {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension ClerkContracts2.ApiKeys.Reply.Delete {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension ClerkContracts2.ApiKeys.Reply.Delete {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension ClerkContracts2.ApiKeys.Reply.Revoke.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.ApiKeys.Reply.Revoke {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}
