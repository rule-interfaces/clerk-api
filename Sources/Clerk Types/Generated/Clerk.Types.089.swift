public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryGroupRoleMapping: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.DirectoryGroupRoleMapping.Object
        public var id: String
        public var directoryId: String
        public var scimDirectoryId: String
        public var directoryGroupId: String
        public var scimGroupId: String
        public var directoryGroupDisplayName: String
        public var scimGroupDisplayName: String
        public var precedence: Int64
        public var createdAt: Int64
        public var updatedAt: Int64
        public var role: Clerk.Role?

        public init(
            id: String,
            directoryId: String,
            scimDirectoryId: String,
            directoryGroupId: String,
            scimGroupId: String,
            directoryGroupDisplayName: String,
            scimGroupDisplayName: String,
            precedence: Int64,
            createdAt: Int64,
            updatedAt: Int64,
            role: Clerk.Role? = nil
        ) {
            self.id = id
            self.directoryId = directoryId
            self.scimDirectoryId = scimDirectoryId
            self.directoryGroupId = directoryGroupId
            self.scimGroupId = scimGroupId
            self.directoryGroupDisplayName = directoryGroupDisplayName
            self.scimGroupDisplayName = scimGroupDisplayName
            self.precedence = precedence
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.role = role
            self.object = .directoryGroupRoleMapping
        }

        private init(
            object: Clerk.DirectoryGroupRoleMapping.Object,
            id: String,
            directoryId: String,
            scimDirectoryId: String,
            directoryGroupId: String,
            scimGroupId: String,
            directoryGroupDisplayName: String,
            scimGroupDisplayName: String,
            precedence: Int64,
            createdAt: Int64,
            updatedAt: Int64,
            role: Clerk.Role?
        ) {
            self.object = object
            self.id = id
            self.directoryId = directoryId
            self.scimDirectoryId = scimDirectoryId
            self.directoryGroupId = directoryGroupId
            self.scimGroupId = scimGroupId
            self.directoryGroupDisplayName = directoryGroupDisplayName
            self.scimGroupDisplayName = scimGroupDisplayName
            self.precedence = precedence
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.role = role
        }
    }
}

extension Clerk.DirectoryGroupRoleMapping.Object {
    public var description: String { rawValue }
}

extension Clerk.DirectoryGroupRoleMapping {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryGroupRoleMapping = "directory_group_role_mapping"
    }
}
