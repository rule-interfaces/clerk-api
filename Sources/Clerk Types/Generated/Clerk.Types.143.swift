public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleSetItem: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.RoleSetItem.Object
        public var id: String
        public var name: String
        public var key: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var description: String?
        public var membersCount: Int64?
        public var hasMembers: Bool?

        public init(id: String, name: String, key: String, createdAt: Int64, updatedAt: Int64, description: String? = nil, membersCount: Int64? = nil, hasMembers: Bool? = nil) {
            self.id = id
            self.name = name
            self.key = key
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.membersCount = membersCount
            self.hasMembers = hasMembers
            self.object = .roleSetItem
        }

        private init(object: Clerk.RoleSetItem.Object, id: String, name: String, key: String, createdAt: Int64, updatedAt: Int64, description: String?, membersCount: Int64?, hasMembers: Bool?) {
            self.object = object
            self.id = id
            self.name = name
            self.key = key
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.membersCount = membersCount
            self.hasMembers = hasMembers
        }
    }
}

extension Clerk.RoleSetItem.Object {
    public var description: String { rawValue }
}

extension Clerk.RoleSetItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roleSetItem = "role_set_item"
    }
}
