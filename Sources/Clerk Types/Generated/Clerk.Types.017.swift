public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Session: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.Session.Object
        public var id: String
        public var userId: String
        public var clientId: String
        public var status: Clerk.Session.Status
        public var lastActiveAt: Int64
        public var expireAt: Int64
        public var abandonAt: Int64
        public var updatedAt: Int64
        public var createdAt: Int64
        public var actor: JSON?
        public var lastActiveOrganizationId: String?
        public var latestActivity: Clerk.SessionActivityResponse?
        public var tasks: [Clerk.SessionTask]?

        public init(
            id: String,
            userId: String,
            clientId: String,
            status: Clerk.Session.Status,
            lastActiveAt: Int64,
            expireAt: Int64,
            abandonAt: Int64,
            updatedAt: Int64,
            createdAt: Int64,
            actor: JSON? = nil,
            lastActiveOrganizationId: String? = nil,
            latestActivity: Clerk.SessionActivityResponse? = nil,
            tasks: [Clerk.SessionTask]? = nil
        ) {
            self.id = id
            self.userId = userId
            self.clientId = clientId
            self.status = status
            self.lastActiveAt = lastActiveAt
            self.expireAt = expireAt
            self.abandonAt = abandonAt
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.actor = actor
            self.lastActiveOrganizationId = lastActiveOrganizationId
            self.latestActivity = latestActivity
            self.tasks = tasks
            self.object = .session
        }

        private init(
            object: Clerk.Session.Object,
            id: String,
            userId: String,
            clientId: String,
            status: Clerk.Session.Status,
            lastActiveAt: Int64,
            expireAt: Int64,
            abandonAt: Int64,
            updatedAt: Int64,
            createdAt: Int64,
            actor: JSON?,
            lastActiveOrganizationId: String?,
            latestActivity: Clerk.SessionActivityResponse?,
            tasks: [Clerk.SessionTask]?
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.clientId = clientId
            self.status = status
            self.lastActiveAt = lastActiveAt
            self.expireAt = expireAt
            self.abandonAt = abandonAt
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.actor = actor
            self.lastActiveOrganizationId = lastActiveOrganizationId
            self.latestActivity = latestActivity
            self.tasks = tasks
        }
    }
}

extension Clerk.Session.Object {
    public var description: String { rawValue }
}

extension Clerk.Session.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "revoked": .revoked
            case "ended": .ended
            case "expired": .expired
            case "removed": .removed
            case "abandoned": .abandoned
            case "replaced": .replaced
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .revoked: "revoked"
        case .ended: "ended"
        case .expired: "expired"
        case .removed: "removed"
        case .abandoned: "abandoned"
        case .replaced: "replaced"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension Clerk.Session {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case session
    }
}

extension Clerk.Session {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case revoked
        case ended
        case expired
        case removed
        case abandoned
        case replaced
        case pending
        case other(String)
    }
}
