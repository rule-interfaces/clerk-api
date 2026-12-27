public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActorToken: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.ActorToken.Object
        public var id: String
        public var status: Clerk.ActorToken.Status
        public var userId: String
        public var actor: JSON
        public var createdAt: Int64
        public var updatedAt: Int64
        public var token: String?
        public var url: String?

        public init(id: String, status: Clerk.ActorToken.Status, userId: String, actor: JSON, createdAt: Int64, updatedAt: Int64, token: String? = nil, url: String? = nil) {
            self.id = id
            self.status = status
            self.userId = userId
            self.actor = actor
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.token = token
            self.url = url
            self.object = .actorToken
        }

        private init(object: Clerk.ActorToken.Object, id: String, status: Clerk.ActorToken.Status, userId: String, actor: JSON, createdAt: Int64, updatedAt: Int64, token: String?, url: String?) {
            self.object = object
            self.id = id
            self.status = status
            self.userId = userId
            self.actor = actor
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.token = token
            self.url = url
        }
    }
}

extension Clerk.ActorToken.Object {
    public var description: String { rawValue }
}

extension Clerk.ActorToken.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "accepted": .accepted
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .accepted: "accepted"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension Clerk.ActorToken {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case actorToken = "actor_token"
    }
}

extension Clerk.ActorToken {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case accepted
        case revoked
        case other(String)
    }
}
