public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2.M2mTokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ClerkContracts2.M2mTokens.Verify.Request.Create) async throws(Clerk.Failure) -> ClerkContracts2.M2mTokens.Verify.Reply.Create
        }
    }
}

extension ClerkContracts2.M2mTokens.Verify: HTTP.Interface {}

extension ClerkContracts2.M2mTokens.Verify.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/m2m_tokens/verify"
        HTTP.Body.json(ClerkContracts2.M2mTokens.Verify.Request.Create.self)
    }
}

extension ClerkContracts2.M2mTokens.Verify {
    public enum Request {}
}

extension ClerkContracts2.M2mTokens.Verify.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}

extension ClerkContracts2.M2mTokens.Verify {
    public enum Reply {}
}

extension ClerkContracts2.M2mTokens.Verify.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.M2mTokens.Verify.Reply.Create.Object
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
            object: ClerkContracts2.M2mTokens.Verify.Reply.Create.Object,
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

extension ClerkContracts2.M2mTokens.Verify.Reply.Create.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.M2mTokens.Verify.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case machineToMachineToken = "machine_to_machine_token"
    }
}
