public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSOBypassAllowlistUser: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.SSOBypassAllowlistUser.Object
        public var userId: String
        public var publicUserData: Clerk.SSOBypassAllowlistPublicUserData
        public var createdAt: Int64
        public var updatedAt: Int64

        public init(userId: String, publicUserData: Clerk.SSOBypassAllowlistPublicUserData, createdAt: Int64, updatedAt: Int64) {
            self.userId = userId
            self.publicUserData = publicUserData
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .ssoBypassAllowlistUser
        }

        private init(object: Clerk.SSOBypassAllowlistUser.Object, userId: String, publicUserData: Clerk.SSOBypassAllowlistPublicUserData, createdAt: Int64, updatedAt: Int64) {
            self.object = object
            self.userId = userId
            self.publicUserData = publicUserData
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Clerk.SSOBypassAllowlistUser.Object {
    public var description: String { rawValue }
}

extension Clerk.SSOBypassAllowlistUser {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssoBypassAllowlistUser = "sso_bypass_allowlist_user"
    }
}
