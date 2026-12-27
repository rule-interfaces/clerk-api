public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RevokedClient: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.RevokedClient.Object
        public var id: String
        public var sessionIds: [String]
        public var sessions: [Clerk.RevokedClientSession]
        public var updatedAt: Int64
        public var createdAt: Int64
        public var revokedAt: Int64?
        public var signInId: String?
        public var signUpId: String?
        public var lastActiveSessionId: String?
        public var lastAuthenticationStrategy: String?

        public init(
            id: String,
            sessionIds: [String],
            sessions: [Clerk.RevokedClientSession],
            updatedAt: Int64,
            createdAt: Int64,
            revokedAt: Int64? = nil,
            signInId: String? = nil,
            signUpId: String? = nil,
            lastActiveSessionId: String? = nil,
            lastAuthenticationStrategy: String? = nil
        ) {
            self.id = id
            self.sessionIds = sessionIds
            self.sessions = sessions
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.revokedAt = revokedAt
            self.signInId = signInId
            self.signUpId = signUpId
            self.lastActiveSessionId = lastActiveSessionId
            self.lastAuthenticationStrategy = lastAuthenticationStrategy
            self.object = .client
        }

        private init(
            object: Clerk.RevokedClient.Object,
            id: String,
            sessionIds: [String],
            sessions: [Clerk.RevokedClientSession],
            updatedAt: Int64,
            createdAt: Int64,
            revokedAt: Int64?,
            signInId: String?,
            signUpId: String?,
            lastActiveSessionId: String?,
            lastAuthenticationStrategy: String?
        ) {
            self.object = object
            self.id = id
            self.sessionIds = sessionIds
            self.sessions = sessions
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.revokedAt = revokedAt
            self.signInId = signInId
            self.signUpId = signUpId
            self.lastActiveSessionId = lastActiveSessionId
            self.lastAuthenticationStrategy = lastAuthenticationStrategy
        }
    }
}

extension Clerk.RevokedClient.Object {
    public var description: String { rawValue }
}

extension Clerk.RevokedClient {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case client
    }
}
