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
    public struct M2mTokens: M2mTokens.Interface, Sendable {
        public protocol Interface {
            var verify: ClerkContracts2.M2mTokens.Verify { get }
            func list(_ query: ClerkContracts2.M2mTokens.Request.ListQuery) async throws(Clerk.Failure) -> ClerkContracts2.M2mTokens.Reply.List
            func create(_ request: ClerkContracts2.M2mTokens.Request.Create) async throws(Clerk.Failure) -> ClerkContracts2.M2mTokens.Reply.Create
            func revoke(m2mTokenId: String, _ request: ClerkContracts2.M2mTokens.Request.Revoke) async throws(Clerk.Failure) -> ClerkContracts2.M2mTokens.Reply.Revoke
        }
    }
}

extension ClerkContracts2.M2mTokens: HTTP.Interface {}

extension ClerkContracts2.M2mTokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/m2m_tokens"
        HTTP.Query.form(ClerkContracts2.M2mTokens.Request.ListQuery.self)
    }
}

extension ClerkContracts2.M2mTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/m2m_tokens"
        HTTP.Body.json(ClerkContracts2.M2mTokens.Request.Create.self)
    }
}

extension ClerkContracts2.M2mTokens.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/m2m_tokens"
        \.m2mTokenId
        "revoke"
        HTTP.Body.json(ClerkContracts2.M2mTokens.Request.Revoke.self)
    }
}

extension ClerkContracts2.M2mTokens {
    public enum Request {}
}

extension ClerkContracts2.M2mTokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var subject: String
        public var revoked: Bool?
        public var expired: Bool?
        public var limit: Double?
        public var offset: Double?

        public init(subject: String, revoked: Bool? = nil, expired: Bool? = nil, limit: Double? = nil, offset: Double? = nil) {
            self.subject = subject
            self.revoked = revoked
            self.expired = expired
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ClerkContracts2.M2mTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tokenFormat: ClerkContracts2.M2mTokens.Request.Create.TokenFormat?
        public var secondsUntilExpiration: Double?
        public var claims: JSON?
        public var minRemainingTtlSeconds: Int64?

        public init(tokenFormat: ClerkContracts2.M2mTokens.Request.Create.TokenFormat? = nil, secondsUntilExpiration: Double? = nil, claims: JSON? = nil, minRemainingTtlSeconds: Int64? = nil) {
            self.tokenFormat = tokenFormat
            self.secondsUntilExpiration = secondsUntilExpiration
            self.claims = claims
            self.minRemainingTtlSeconds = minRemainingTtlSeconds
        }
    }
}

extension ClerkContracts2.M2mTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var revocationReason: String?

        public init(revocationReason: String? = nil) {
            self.revocationReason = revocationReason
        }
    }
}

extension ClerkContracts2.M2mTokens {
    public enum Reply {}
}

extension ClerkContracts2.M2mTokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var m2mTokens: [ClerkContracts2.M2mTokens.Reply.List.M2mTokens]
        public var totalCount: Double

        public init(m2mTokens: [ClerkContracts2.M2mTokens.Reply.List.M2mTokens], totalCount: Double) {
            self.m2mTokens = m2mTokens
            self.totalCount = totalCount
        }
    }
}

extension ClerkContracts2.M2mTokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.M2mTokens.Reply.Create.Object
        public var id: String
        public var subject: String
        public var token: String
        public var revoked: Bool
        public var expired: Bool
        public var createdAt: Double
        public var updatedAt: Double
        public var claims: JSON?
        public var scopes: [String]?
        public var revocationReason: String?
        public var expiration: Double?
        public var lastUsedAt: Double?

        public init(
            id: String,
            subject: String,
            token: String,
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            claims: JSON? = nil,
            scopes: [String]? = nil,
            revocationReason: String? = nil,
            expiration: Double? = nil,
            lastUsedAt: Double? = nil
        ) {
            self.id = id
            self.subject = subject
            self.token = token
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.claims = claims
            self.scopes = scopes
            self.revocationReason = revocationReason
            self.expiration = expiration
            self.lastUsedAt = lastUsedAt
            self.object = .machineToMachineToken
        }

        private init(
            object: ClerkContracts2.M2mTokens.Reply.Create.Object,
            id: String,
            subject: String,
            token: String,
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            claims: JSON?,
            scopes: [String]?,
            revocationReason: String?,
            expiration: Double?,
            lastUsedAt: Double?
        ) {
            self.object = object
            self.id = id
            self.subject = subject
            self.token = token
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.claims = claims
            self.scopes = scopes
            self.revocationReason = revocationReason
            self.expiration = expiration
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension ClerkContracts2.M2mTokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.M2mTokens.Reply.Revoke.Object
        public var id: String
        public var subject: String
        public var revoked: Bool
        public var expired: Bool
        public var createdAt: Double
        public var updatedAt: Double
        public var claims: JSON?
        public var scopes: [String]?
        public var revocationReason: String?
        public var expiration: Double?
        public var lastUsedAt: Double?

        public init(
            id: String,
            subject: String,
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            claims: JSON? = nil,
            scopes: [String]? = nil,
            revocationReason: String? = nil,
            expiration: Double? = nil,
            lastUsedAt: Double? = nil
        ) {
            self.id = id
            self.subject = subject
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.claims = claims
            self.scopes = scopes
            self.revocationReason = revocationReason
            self.expiration = expiration
            self.lastUsedAt = lastUsedAt
            self.object = .machineToMachineToken
        }

        private init(
            object: ClerkContracts2.M2mTokens.Reply.Revoke.Object,
            id: String,
            subject: String,
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            claims: JSON?,
            scopes: [String]?,
            revocationReason: String?,
            expiration: Double?,
            lastUsedAt: Double?
        ) {
            self.object = object
            self.id = id
            self.subject = subject
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.claims = claims
            self.scopes = scopes
            self.revocationReason = revocationReason
            self.expiration = expiration
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension ClerkContracts2.M2mTokens.Reply.List.M2mTokens.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.M2mTokens.Reply.List.M2mTokens {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case machineToMachineToken = "machine_to_machine_token"
    }
}

extension ClerkContracts2.M2mTokens.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct M2mTokens: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.M2mTokens.Reply.List.M2mTokens.Object
        public var id: String
        public var subject: String
        public var revoked: Bool
        public var expired: Bool
        public var createdAt: Double
        public var updatedAt: Double
        public var claims: JSON?
        public var scopes: [String]?
        public var revocationReason: String?
        public var expiration: Double?
        public var lastUsedAt: Double?

        public init(
            id: String,
            subject: String,
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            claims: JSON? = nil,
            scopes: [String]? = nil,
            revocationReason: String? = nil,
            expiration: Double? = nil,
            lastUsedAt: Double? = nil
        ) {
            self.id = id
            self.subject = subject
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.claims = claims
            self.scopes = scopes
            self.revocationReason = revocationReason
            self.expiration = expiration
            self.lastUsedAt = lastUsedAt
            self.object = .machineToMachineToken
        }

        private init(
            object: ClerkContracts2.M2mTokens.Reply.List.M2mTokens.Object,
            id: String,
            subject: String,
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            claims: JSON?,
            scopes: [String]?,
            revocationReason: String?,
            expiration: Double?,
            lastUsedAt: Double?
        ) {
            self.object = object
            self.id = id
            self.subject = subject
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.claims = claims
            self.scopes = scopes
            self.revocationReason = revocationReason
            self.expiration = expiration
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension ClerkContracts2.M2mTokens.Request.Create.TokenFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opaque": .opaque
            case "jwt": .jwt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .opaque: "opaque"
        case .jwt: "jwt"
        case .other(let value): value
        }
    }
}

extension ClerkContracts2.M2mTokens.Request.Create {
    public enum TokenFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case opaque
        case jwt
        case other(String)
    }
}

extension ClerkContracts2.M2mTokens.Reply.Create.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.M2mTokens.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case machineToMachineToken = "machine_to_machine_token"
    }
}

extension ClerkContracts2.M2mTokens.Reply.Revoke.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.M2mTokens.Reply.Revoke {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case machineToMachineToken = "machine_to_machine_token"
    }
}
