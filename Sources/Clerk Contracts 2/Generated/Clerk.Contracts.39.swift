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
    public struct ScimDirectories: ScimDirectories.Interface, Sendable {
        public protocol Interface {
            var groupRoleMappings: ClerkContracts2.ScimDirectories.GroupRoleMappings { get }
            func list(_ query: ClerkContracts2.ScimDirectories.Request.ListQuery) async throws(Clerk.Failure) -> ClerkContracts2.ScimDirectories.Reply.List
            func create(_ request: ClerkContracts2.ScimDirectories.Request.Create) async throws(Clerk.Failure) -> Clerk.SCIMDirectory
            func get(scimDirectoryId: String) async throws(Clerk.Failure) -> Clerk.SCIMDirectory
            func update(scimDirectoryId: String, _ request: ClerkContracts2.ScimDirectories.Request.Update) async throws(Clerk.Failure) -> Clerk.SCIMDirectory
            func delete(scimDirectoryId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
            func rotateApiKey(scimDirectoryId: String) async throws(Clerk.Failure) -> Clerk.SCIMDirectory
        }
    }
}

extension ClerkContracts2.ScimDirectories: HTTP.Interface {}

extension ClerkContracts2.ScimDirectories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/scim_directories"
        HTTP.Query.form(ClerkContracts2.ScimDirectories.Request.ListQuery.self)
    }
}

extension ClerkContracts2.ScimDirectories.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/scim_directories"
        HTTP.Body.json(ClerkContracts2.ScimDirectories.Request.Create.self)
    }
}

extension ClerkContracts2.ScimDirectories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/scim_directories"
        \.scimDirectoryId
    }
}

extension ClerkContracts2.ScimDirectories.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/scim_directories"
        \.scimDirectoryId
        HTTP.Body.json(ClerkContracts2.ScimDirectories.Request.Update.self)
    }
}

extension ClerkContracts2.ScimDirectories.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/scim_directories"
        \.scimDirectoryId
    }
}

extension ClerkContracts2.ScimDirectories.RotateApiKey: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/scim_directories"
        \.scimDirectoryId
        "rotate_api_key"
    }
}

extension ClerkContracts2.ScimDirectories {
    public enum Request {}
}

extension ClerkContracts2.ScimDirectories.Request {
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

extension ClerkContracts2.ScimDirectories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enterpriseConnectionId: String
        public var provider: String
        public var name: String?
        public var groupRoleMappings: [ClerkContracts2.ScimDirectories.Request.Create.GroupRoleMappings]?

        public init(enterpriseConnectionId: String, provider: String, name: String? = nil, groupRoleMappings: [ClerkContracts2.ScimDirectories.Request.Create.GroupRoleMappings]? = nil) {
            self.enterpriseConnectionId = enterpriseConnectionId
            self.provider = provider
            self.name = name
            self.groupRoleMappings = groupRoleMappings
        }
    }
}

extension ClerkContracts2.ScimDirectories.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var enabled: Bool?
        public var paused: Bool?
        public var provider: String?
        public var attributeMapping: [String: String?]?
        public var groupRoleMappingEnabled: Bool?
        public var customAttributes: [ClerkContracts2.ScimDirectories.Request.Update.CustomAttributes]?

        public init(
            name: String? = nil,
            enabled: Bool? = nil,
            paused: Bool? = nil,
            provider: String? = nil,
            attributeMapping: [String: String?]? = nil,
            groupRoleMappingEnabled: Bool? = nil,
            customAttributes: [ClerkContracts2.ScimDirectories.Request.Update.CustomAttributes]? = nil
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

extension ClerkContracts2.ScimDirectories {
    public enum Reply {}
}

extension ClerkContracts2.ScimDirectories.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.SCIMDirectory]
        public var totalCount: Int64

        public init(data: [Clerk.SCIMDirectory], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension ClerkContracts2.ScimDirectories.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRoleMappings: Hashable, Sendable, JSON.Coded {
        public var scimGroupId: String
        public var roleId: String
        public var scimGroupDisplayName: String?
        public var precedence: Int64?

        public init(scimGroupId: String, roleId: String, scimGroupDisplayName: String? = nil, precedence: Int64? = nil) {
            self.scimGroupId = scimGroupId
            self.roleId = roleId
            self.scimGroupDisplayName = scimGroupDisplayName
            self.precedence = precedence
        }
    }
}

extension ClerkContracts2.ScimDirectories.Request.Update {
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
