public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SCIMGroupRoleMapping: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.SCIMGroupRoleMapping.Object
        public var id: String
        public var scimDirectoryId: String
        public var directoryId: String
        public var scimGroupId: String
        public var directoryGroupId: String
        public var scimGroupDisplayName: String
        public var directoryGroupDisplayName: String
        public var precedence: Int64
        public var createdAt: Int64
        public var updatedAt: Int64
        public var role: Clerk.Role?

        public init(
            id: String,
            scimDirectoryId: String,
            directoryId: String,
            scimGroupId: String,
            directoryGroupId: String,
            scimGroupDisplayName: String,
            directoryGroupDisplayName: String,
            precedence: Int64,
            createdAt: Int64,
            updatedAt: Int64,
            role: Clerk.Role? = nil
        ) {
            self.id = id
            self.scimDirectoryId = scimDirectoryId
            self.directoryId = directoryId
            self.scimGroupId = scimGroupId
            self.directoryGroupId = directoryGroupId
            self.scimGroupDisplayName = scimGroupDisplayName
            self.directoryGroupDisplayName = directoryGroupDisplayName
            self.precedence = precedence
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.role = role
            self.object = .scimGroupRoleMapping
        }

        private init(
            object: Clerk.SCIMGroupRoleMapping.Object,
            id: String,
            scimDirectoryId: String,
            directoryId: String,
            scimGroupId: String,
            directoryGroupId: String,
            scimGroupDisplayName: String,
            directoryGroupDisplayName: String,
            precedence: Int64,
            createdAt: Int64,
            updatedAt: Int64,
            role: Clerk.Role?
        ) {
            self.object = object
            self.id = id
            self.scimDirectoryId = scimDirectoryId
            self.directoryId = directoryId
            self.scimGroupId = scimGroupId
            self.directoryGroupId = directoryGroupId
            self.scimGroupDisplayName = scimGroupDisplayName
            self.directoryGroupDisplayName = directoryGroupDisplayName
            self.precedence = precedence
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.role = role
        }
    }
}

extension Clerk.SCIMGroupRoleMapping.Object {
    public var description: String { rawValue }
}

extension Clerk.SCIMGroupRoleMapping {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scimGroupRoleMapping = "scim_group_role_mapping"
    }
}
