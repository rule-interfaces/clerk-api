public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Instance: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.Instance.Object
        public var id: String
        public var environmentType: String
        public var allowedSubdomains: [String]
        public var subdomainAllowlistEnabled: Bool
        public var allowedOrigins: [String]?
        public var workspaceId: String?
        public var maxAllowedUsers: Int64?

        public init(
            id: String,
            environmentType: String,
            allowedSubdomains: [String],
            subdomainAllowlistEnabled: Bool,
            allowedOrigins: [String]? = nil,
            workspaceId: String? = nil,
            maxAllowedUsers: Int64? = nil
        ) {
            self.id = id
            self.environmentType = environmentType
            self.allowedSubdomains = allowedSubdomains
            self.subdomainAllowlistEnabled = subdomainAllowlistEnabled
            self.allowedOrigins = allowedOrigins
            self.workspaceId = workspaceId
            self.maxAllowedUsers = maxAllowedUsers
            self.object = .instance
        }

        private init(
            object: Clerk.Instance.Object,
            id: String,
            environmentType: String,
            allowedSubdomains: [String],
            subdomainAllowlistEnabled: Bool,
            allowedOrigins: [String]?,
            workspaceId: String?,
            maxAllowedUsers: Int64?
        ) {
            self.object = object
            self.id = id
            self.environmentType = environmentType
            self.allowedSubdomains = allowedSubdomains
            self.subdomainAllowlistEnabled = subdomainAllowlistEnabled
            self.allowedOrigins = allowedOrigins
            self.workspaceId = workspaceId
            self.maxAllowedUsers = maxAllowedUsers
        }
    }
}

extension Clerk.Instance.Object {
    public var description: String { rawValue }
}

extension Clerk.Instance {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case instance
    }
}
