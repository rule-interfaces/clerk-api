public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdminPortalLinkTokens: AdminPortalLinkTokens.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ClerkContracts2.AdminPortalLinkTokens.Request.Create) async throws(Clerk.Failure) -> ClerkContracts2.AdminPortalLinkTokens.Reply.Create
            func revoke(
                adminPortalLinkTokenId: String,
                _ request: ClerkContracts2.AdminPortalLinkTokens.Request.Revoke
            ) async throws(Clerk.Failure) -> ClerkContracts2.AdminPortalLinkTokens.Reply.Revoke
        }
    }
}

extension ClerkContracts2.AdminPortalLinkTokens: HTTP.Interface {}

extension ClerkContracts2.AdminPortalLinkTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/admin_portal_link_tokens"
        HTTP.Body.json(ClerkContracts2.AdminPortalLinkTokens.Request.Create.self)
    }
}

extension ClerkContracts2.AdminPortalLinkTokens.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/admin_portal_link_tokens"
        \.adminPortalLinkTokenId
        "revoke"
        HTTP.Body.json(ClerkContracts2.AdminPortalLinkTokens.Request.Revoke.self)
    }
}

extension ClerkContracts2.AdminPortalLinkTokens {
    public enum Request {}
}

extension ClerkContracts2.AdminPortalLinkTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String?
        public var itContactId: String?
        public var scopes: [String]?
        public var secondsUntilExpiration: Int64?

        public init(organizationId: String? = nil, itContactId: String? = nil, scopes: [String]? = nil, secondsUntilExpiration: Int64? = nil) {
            self.organizationId = organizationId
            self.itContactId = itContactId
            self.scopes = scopes
            self.secondsUntilExpiration = secondsUntilExpiration
        }
    }
}

extension ClerkContracts2.AdminPortalLinkTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var revocationReason: String?

        public init(revocationReason: String? = nil) {
            self.revocationReason = revocationReason
        }
    }
}

extension ClerkContracts2.AdminPortalLinkTokens {
    public enum Reply {}
}

extension ClerkContracts2.AdminPortalLinkTokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.AdminPortalLinkTokens.Reply.Create.Object
        public var id: String
        public var adminPortalLinkId: String
        public var instanceId: String
        public var token: String
        public var revoked: Bool
        public var expired: Bool
        public var createdAt: Double
        public var updatedAt: Double
        public var organizationId: String?
        public var itContactId: String?
        public var scopes: [String]?
        public var revocationReason: String?
        public var expiration: Double?

        public init(
            id: String,
            adminPortalLinkId: String,
            instanceId: String,
            token: String,
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            organizationId: String? = nil,
            itContactId: String? = nil,
            scopes: [String]? = nil,
            revocationReason: String? = nil,
            expiration: Double? = nil
        ) {
            self.id = id
            self.adminPortalLinkId = adminPortalLinkId
            self.instanceId = instanceId
            self.token = token
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.itContactId = itContactId
            self.scopes = scopes
            self.revocationReason = revocationReason
            self.expiration = expiration
            self.object = .adminPortalLinkToken
        }

        private init(
            object: ClerkContracts2.AdminPortalLinkTokens.Reply.Create.Object,
            id: String,
            adminPortalLinkId: String,
            instanceId: String,
            token: String,
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            organizationId: String?,
            itContactId: String?,
            scopes: [String]?,
            revocationReason: String?,
            expiration: Double?
        ) {
            self.object = object
            self.id = id
            self.adminPortalLinkId = adminPortalLinkId
            self.instanceId = instanceId
            self.token = token
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.itContactId = itContactId
            self.scopes = scopes
            self.revocationReason = revocationReason
            self.expiration = expiration
        }
    }
}

extension ClerkContracts2.AdminPortalLinkTokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.AdminPortalLinkTokens.Reply.Revoke.Object
        public var id: String
        public var adminPortalLinkId: String
        public var instanceId: String
        public var revoked: Bool
        public var expired: Bool
        public var createdAt: Double
        public var updatedAt: Double
        public var organizationId: String?
        public var itContactId: String?
        public var scopes: [String]?
        public var revocationReason: String?
        public var expiration: Double?

        public init(
            id: String,
            adminPortalLinkId: String,
            instanceId: String,
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            organizationId: String? = nil,
            itContactId: String? = nil,
            scopes: [String]? = nil,
            revocationReason: String? = nil,
            expiration: Double? = nil
        ) {
            self.id = id
            self.adminPortalLinkId = adminPortalLinkId
            self.instanceId = instanceId
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.itContactId = itContactId
            self.scopes = scopes
            self.revocationReason = revocationReason
            self.expiration = expiration
            self.object = .adminPortalLinkToken
        }

        private init(
            object: ClerkContracts2.AdminPortalLinkTokens.Reply.Revoke.Object,
            id: String,
            adminPortalLinkId: String,
            instanceId: String,
            revoked: Bool,
            expired: Bool,
            createdAt: Double,
            updatedAt: Double,
            organizationId: String?,
            itContactId: String?,
            scopes: [String]?,
            revocationReason: String?,
            expiration: Double?
        ) {
            self.object = object
            self.id = id
            self.adminPortalLinkId = adminPortalLinkId
            self.instanceId = instanceId
            self.revoked = revoked
            self.expired = expired
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.itContactId = itContactId
            self.scopes = scopes
            self.revocationReason = revocationReason
            self.expiration = expiration
        }
    }
}

extension ClerkContracts2.AdminPortalLinkTokens.Reply.Create.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.AdminPortalLinkTokens.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminPortalLinkToken = "admin_portal_link_token"
    }
}

extension ClerkContracts2.AdminPortalLinkTokens.Reply.Revoke.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.AdminPortalLinkTokens.Reply.Revoke {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case adminPortalLinkToken = "admin_portal_link_token"
    }
}
