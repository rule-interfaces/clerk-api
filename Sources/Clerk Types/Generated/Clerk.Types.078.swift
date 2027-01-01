public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleSet: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.RoleSet.Object
        public var id: String
        public var name: String
        public var key: String
        public var roles: [Clerk.RoleSetItem]
        public var type: Clerk.RoleSet.TypeValue
        public var createdAt: Int64
        public var updatedAt: Int64
        public var description: String?
        public var defaultRole: Clerk.RoleSet.DefaultRole?
        public var creatorRole: Clerk.RoleSet.CreatorRole?
        public var roleSetMigration: Clerk.RoleSet.RoleSetMigration?

        @inline(never)
        public init(
            id: String,
            name: String,
            key: String,
            roles: [Clerk.RoleSetItem],
            type: Clerk.RoleSet.TypeValue,
            createdAt: Int64,
            updatedAt: Int64,
            description: String? = nil,
            defaultRole: Clerk.RoleSet.DefaultRole? = nil,
            creatorRole: Clerk.RoleSet.CreatorRole? = nil,
            roleSetMigration: Clerk.RoleSet.RoleSetMigration? = nil
        ) {
            self.id = id
            self.name = name
            self.key = key
            self.roles = roles
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.defaultRole = defaultRole
            self.creatorRole = creatorRole
            self.roleSetMigration = roleSetMigration
            self.object = .roleSet
        }

        private init(
            object: Clerk.RoleSet.Object,
            id: String,
            name: String,
            key: String,
            roles: [Clerk.RoleSetItem],
            type: Clerk.RoleSet.TypeValue,
            createdAt: Int64,
            updatedAt: Int64,
            description: String?,
            defaultRole: Clerk.RoleSet.DefaultRole?,
            creatorRole: Clerk.RoleSet.CreatorRole?,
            roleSetMigration: Clerk.RoleSet.RoleSetMigration?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.key = key
            self.roles = roles
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.defaultRole = defaultRole
            self.creatorRole = creatorRole
            self.roleSetMigration = roleSetMigration
        }
    }
}

extension Clerk.RoleSet.Object {
    public var description: String { rawValue }
}

extension Clerk.RoleSet.DefaultRole.Object {
    public var description: String { rawValue }
}

extension Clerk.RoleSet.DefaultRole {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roleSetItem = "role_set_item"
    }
}

extension Clerk.RoleSet.CreatorRole.Object {
    public var description: String { rawValue }
}

extension Clerk.RoleSet.CreatorRole {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roleSetItem = "role_set_item"
    }
}

extension Clerk.RoleSet.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initial": .initial
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initial: "initial"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Clerk.RoleSet.RoleSetMigration.Object {
    public var description: String { rawValue }
}

extension Clerk.RoleSet.RoleSetMigration {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roleSetMigration = "role_set_migration"
    }
}

extension Clerk.RoleSet {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roleSet = "role_set"
    }
}

extension Clerk.RoleSet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultRole: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.RoleSet.DefaultRole.Object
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

        private init(
            object: Clerk.RoleSet.DefaultRole.Object,
            id: String,
            name: String,
            key: String,
            createdAt: Int64,
            updatedAt: Int64,
            description: String?,
            membersCount: Int64?,
            hasMembers: Bool?
        ) {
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

extension Clerk.RoleSet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatorRole: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.RoleSet.CreatorRole.Object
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

        private init(
            object: Clerk.RoleSet.CreatorRole.Object,
            id: String,
            name: String,
            key: String,
            createdAt: Int64,
            updatedAt: Int64,
            description: String?,
            membersCount: Int64?,
            hasMembers: Bool?
        ) {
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

extension Clerk.RoleSet {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initial
        case custom
        case other(String)
    }
}

extension Clerk.RoleSet {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleSetMigration: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.RoleSet.RoleSetMigration.Object
        public var id: String
        public var instanceId: String
        public var sourceRoleSetId: String
        public var triggerType: String
        public var status: String
        public var migratedMembers: Int64
        public var createdAt: Int64
        public var updatedAt: Int64
        public var organizationId: String?
        public var destRoleSetId: String?
        public var mappings: [String: String]?
        public var startedAt: Int64?
        public var completedAt: Int64?

        public init(
            id: String,
            instanceId: String,
            sourceRoleSetId: String,
            triggerType: String,
            status: String,
            migratedMembers: Int64,
            createdAt: Int64,
            updatedAt: Int64,
            organizationId: String? = nil,
            destRoleSetId: String? = nil,
            mappings: [String: String]? = nil,
            startedAt: Int64? = nil,
            completedAt: Int64? = nil
        ) {
            self.id = id
            self.instanceId = instanceId
            self.sourceRoleSetId = sourceRoleSetId
            self.triggerType = triggerType
            self.status = status
            self.migratedMembers = migratedMembers
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.destRoleSetId = destRoleSetId
            self.mappings = mappings
            self.startedAt = startedAt
            self.completedAt = completedAt
            self.object = .roleSetMigration
        }

        private init(
            object: Clerk.RoleSet.RoleSetMigration.Object,
            id: String,
            instanceId: String,
            sourceRoleSetId: String,
            triggerType: String,
            status: String,
            migratedMembers: Int64,
            createdAt: Int64,
            updatedAt: Int64,
            organizationId: String?,
            destRoleSetId: String?,
            mappings: [String: String]?,
            startedAt: Int64?,
            completedAt: Int64?
        ) {
            self.object = object
            self.id = id
            self.instanceId = instanceId
            self.sourceRoleSetId = sourceRoleSetId
            self.triggerType = triggerType
            self.status = status
            self.migratedMembers = migratedMembers
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.destRoleSetId = destRoleSetId
            self.mappings = mappings
            self.startedAt = startedAt
            self.completedAt = completedAt
        }
    }
}
