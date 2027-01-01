public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Directories: Directories.Interface, Sendable {
        public protocol Interface {
            var groups: ClerkContracts2.Directories.Groups { get }
            var groupRoleMappings: ClerkContracts2.Directories.GroupRoleMappings { get }
            func list(_ query: ClerkContracts2.Directories.Request.ListQuery) async throws(Clerk.Failure) -> ClerkContracts2.Directories.Reply.List
            func create(_ request: ClerkContracts2.Directories.Request.Create) async throws(Clerk.Failure) -> Clerk.Directory
            func get(directoryId: String) async throws(Clerk.Failure) -> Clerk.Directory
            func update(directoryId: String, _ request: ClerkContracts2.Directories.Request.Update) async throws(Clerk.Failure) -> Clerk.Directory
            func delete(directoryId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
            func rotateApiKey(directoryId: String) async throws(Clerk.Failure) -> Clerk.Directory
        }
    }
}

extension ClerkContracts2.Directories: HTTP.Interface {}

extension ClerkContracts2.Directories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/directories"
        HTTP.Query.form(ClerkContracts2.Directories.Request.ListQuery.self)
    }
}

extension ClerkContracts2.Directories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/directories"
        HTTP.Body.json(ClerkContracts2.Directories.Request.Create.self)
    }
}

extension ClerkContracts2.Directories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/directories"
        \.directoryId
    }
}

extension ClerkContracts2.Directories.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/directories"
        \.directoryId
        HTTP.Body.json(ClerkContracts2.Directories.Request.Update.self)
    }
}

extension ClerkContracts2.Directories.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/directories"
        \.directoryId
    }
}

extension ClerkContracts2.Directories.RotateApiKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/directories"
        \.directoryId
        "rotate_api_key"
    }
}

extension ClerkContracts2.Directories {
    public enum Request {}
}

extension ClerkContracts2.Directories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ClerkContracts2.Directories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var enterpriseConnectionId: String?
        public var name: String?
        public var groupRoleMappings: [ClerkContracts2.Directories.Request.Create.GroupRoleMappings]?

        public init(provider: String, enterpriseConnectionId: String? = nil, name: String? = nil, groupRoleMappings: [ClerkContracts2.Directories.Request.Create.GroupRoleMappings]? = nil) {
            self.provider = provider
            self.enterpriseConnectionId = enterpriseConnectionId
            self.name = name
            self.groupRoleMappings = groupRoleMappings
        }
    }
}

extension ClerkContracts2.Directories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var enabled: Bool?
        public var paused: Bool?
        public var provider: String?
        public var attributeMapping: [String: String?]?
        public var groupRoleMappingEnabled: Bool?
        public var customAttributes: [ClerkContracts2.Directories.Request.Update.CustomAttributes]?

        public init(
            name: String? = nil,
            enabled: Bool? = nil,
            paused: Bool? = nil,
            provider: String? = nil,
            attributeMapping: [String: String?]? = nil,
            groupRoleMappingEnabled: Bool? = nil,
            customAttributes: [ClerkContracts2.Directories.Request.Update.CustomAttributes]? = nil
        ) {
            self.name = name
            self.enabled = enabled
            self.paused = paused
            self.provider = provider
            self.attributeMapping = attributeMapping
            self.groupRoleMappingEnabled = groupRoleMappingEnabled
            self.customAttributes = customAttributes
        }
    }
}

extension ClerkContracts2.Directories {
    public enum Reply {}
}

extension ClerkContracts2.Directories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.Directory]
        public var totalCount: Int64

        public init(data: [Clerk.Directory], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension ClerkContracts2.Directories.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRoleMappings: Hashable, Sendable, JSON.Coded {
        public var roleId: String
        public var directoryGroupId: String?
        public var scimGroupId: String?
        public var directoryGroupDisplayName: String?
        public var scimGroupDisplayName: String?
        public var precedence: Int64?

        public init(
            roleId: String,
            directoryGroupId: String? = nil,
            scimGroupId: String? = nil,
            directoryGroupDisplayName: String? = nil,
            scimGroupDisplayName: String? = nil,
            precedence: Int64? = nil
        ) {
            self.roleId = roleId
            self.directoryGroupId = directoryGroupId
            self.scimGroupId = scimGroupId
            self.directoryGroupDisplayName = directoryGroupDisplayName
            self.scimGroupDisplayName = scimGroupDisplayName
            self.precedence = precedence
        }
    }
}

extension ClerkContracts2.Directories.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var key: String
        public var ssoPath: String?
        public var scimPath: String?
        public var directoryPath: String?
        public var multiValued: Bool?

        public init(name: String, key: String, ssoPath: String? = nil, scimPath: String? = nil, directoryPath: String? = nil, multiValued: Bool? = nil) {
            self.name = name
            self.key = key
            self.ssoPath = ssoPath
            self.scimPath = scimPath
            self.directoryPath = directoryPath
            self.multiValued = multiValued
        }
    }
}
