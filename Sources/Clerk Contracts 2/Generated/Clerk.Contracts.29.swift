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
    public struct OrganizationPermissions: OrganizationPermissions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ClerkContracts2.OrganizationPermissions.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.Permissions
            func create(_ request: ClerkContracts2.OrganizationPermissions.Request.Create) async throws(Clerk.Failure) -> Clerk.Permission
            func get(permissionId: String) async throws(Clerk.Failure) -> Clerk.Permission
            func update(permissionId: String, _ request: ClerkContracts2.OrganizationPermissions.Request.Update) async throws(Clerk.Failure) -> Clerk.Permission
            func delete(permissionId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts2.OrganizationPermissions: HTTP.Interface {}

extension ClerkContracts2.OrganizationPermissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization_permissions"
        HTTP.Query.form(ClerkContracts2.OrganizationPermissions.Request.ListQuery.self)
    }
}

extension ClerkContracts2.OrganizationPermissions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization_permissions"
        HTTP.Body.json(ClerkContracts2.OrganizationPermissions.Request.Create.self)
    }
}

extension ClerkContracts2.OrganizationPermissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization_permissions"
        \.permissionId
    }
}

extension ClerkContracts2.OrganizationPermissions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/organization_permissions"
        \.permissionId
        HTTP.Body.json(ClerkContracts2.OrganizationPermissions.Request.Update.self)
    }
}

extension ClerkContracts2.OrganizationPermissions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization_permissions"
        \.permissionId
    }
}

extension ClerkContracts2.OrganizationPermissions {
    public enum Request {}
}

extension ClerkContracts2.OrganizationPermissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var query: String?
        public var orderBy: String?
        public var limit: Int64?
        public var offset: Int64?

        public init(query: String? = nil, orderBy: String? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.query = query
            self.orderBy = orderBy
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ClerkContracts2.OrganizationPermissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var key: String
        public var description: String?

        public init(name: String, key: String, description: String? = nil) {
            self.name = name
            self.key = key
            self.description = description
        }
    }
}

extension ClerkContracts2.OrganizationPermissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var key: String?
        public var description: String?

        public init(name: String? = nil, key: String? = nil, description: String? = nil) {
            self.name = name
            self.key = key
            self.description = description
        }
    }
}
