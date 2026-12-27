public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2.Directories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GroupRoleMappings: GroupRoleMappings.Interface, Sendable {
        public protocol Interface {
            func list(directoryId: String) async throws(Clerk.Failure) -> ClerkContracts2.Directories.GroupRoleMappings.Reply.List
            func create(directoryId: String, _ request: ClerkContracts2.Directories.GroupRoleMappings.Request.Create) async throws(Clerk.Failure) -> Clerk.DirectoryGroupRoleMapping
            func replace(
                directoryId: String,
                _ request: ClerkContracts2.Directories.GroupRoleMappings.Request.Replace
            ) async throws(Clerk.Failure) -> ClerkContracts2.Directories.GroupRoleMappings.Reply.Replace
            func delete(directoryId: String, mappingId: String) async throws(Clerk.Failure) -> ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete
        }
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings: HTTP.Interface {}

extension ClerkContracts2.Directories.GroupRoleMappings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/directories"
        \.directoryId
        "group_role_mappings"
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/directories"
        \.directoryId
        "group_role_mappings"
        HTTP.Body.json(ClerkContracts2.Directories.GroupRoleMappings.Request.Create.self)
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/directories"
        \.directoryId
        "group_role_mappings"
        HTTP.Body.json(ClerkContracts2.Directories.GroupRoleMappings.Request.Replace.self)
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/directories"
        \.directoryId
        "group_role_mappings"
        \.mappingId
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings {
    public enum Request {}
}

extension ClerkContracts2.Directories.GroupRoleMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var roleId: String
        public var directoryGroupId: String?
        public var scimGroupId: String?
        public var precedence: Int64?

        public init(roleId: String, directoryGroupId: String? = nil, scimGroupId: String? = nil, precedence: Int64? = nil) {
            self.roleId = roleId
            self.directoryGroupId = directoryGroupId
            self.scimGroupId = scimGroupId
            self.precedence = precedence
        }
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var mappings: [ClerkContracts2.Directories.GroupRoleMappings.Request.Replace.Mappings]

        public init(mappings: [ClerkContracts2.Directories.GroupRoleMappings.Request.Replace.Mappings]) {
            self.mappings = mappings
        }
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings {
    public enum Reply {}
}

extension ClerkContracts2.Directories.GroupRoleMappings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.DirectoryGroupRoleMapping]
        public var totalCount: Int64

        public init(data: [Clerk.DirectoryGroupRoleMapping], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.DirectoryGroupRoleMapping]
        public var totalCount: Int64

        public init(data: [Clerk.DirectoryGroupRoleMapping], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete.Object
        public var id: String
        public let deleted: ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete.Deleted

        public init(id: String) {
            self.id = id
            self.object = .directoryGroupRoleMapping
            self.deleted = .`true`
        }

        private init(object: ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete.Object, id: String, deleted: ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete.Deleted) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Mappings: Hashable, Sendable, JSON.Coded {
        public var roleId: String
        public var directoryGroupId: String?
        public var scimGroupId: String?

        public init(roleId: String, directoryGroupId: String? = nil, scimGroupId: String? = nil) {
            self.roleId = roleId
            self.directoryGroupId = directoryGroupId
            self.scimGroupId = scimGroupId
        }
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete.Object {
    public var description: String { rawValue }
}

extension ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete.Deleted {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryGroupRoleMapping = "directory_group_role_mapping"
    }
}

extension ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
