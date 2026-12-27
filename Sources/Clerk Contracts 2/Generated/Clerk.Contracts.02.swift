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
    public struct OrganizationRoles: OrganizationRoles.Interface, Sendable {
        public protocol Interface {
            var permissions: ClerkContracts2.OrganizationRoles.Permissions { get }
            func list(_ query: ClerkContracts2.OrganizationRoles.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.Roles
            func create(_ request: ClerkContracts2.OrganizationRoles.Request.Create) async throws(Clerk.Failure) -> Clerk.Role
            func get(organizationRoleId: String) async throws(Clerk.Failure) -> Clerk.Role
            func update(organizationRoleId: String, _ request: ClerkContracts2.OrganizationRoles.Request.Update) async throws(Clerk.Failure) -> Clerk.Role
            func delete(organizationRoleId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts2.OrganizationRoles: HTTP.Interface {}

extension ClerkContracts2.OrganizationRoles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization_roles"
        HTTP.Query.form(ClerkContracts2.OrganizationRoles.Request.ListQuery.self)
    }
}

extension ClerkContracts2.OrganizationRoles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization_roles"
        HTTP.Body.json(ClerkContracts2.OrganizationRoles.Request.Create.self)
    }
}

extension ClerkContracts2.OrganizationRoles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization_roles"
        \.organizationRoleId
    }
}

extension ClerkContracts2.OrganizationRoles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/organization_roles"
        \.organizationRoleId
        HTTP.Body.json(ClerkContracts2.OrganizationRoles.Request.Update.self)
    }
}

extension ClerkContracts2.OrganizationRoles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization_roles"
        \.organizationRoleId
    }
}

extension ClerkContracts2.OrganizationRoles {
    public enum Request {}
}

extension ClerkContracts2.OrganizationRoles.Request {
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

extension ClerkContracts2.OrganizationRoles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var key: String
        public var description: String?
        public var permissions: [String]?
        public var includeInInitialRoleSet: Bool?

        public init(name: String, key: String, description: String? = nil, permissions: [String]? = nil, includeInInitialRoleSet: Bool? = nil) {
            self.name = name
            self.key = key
            self.description = description
            self.permissions = permissions
            self.includeInInitialRoleSet = includeInInitialRoleSet
        }
    }
}

extension ClerkContracts2.OrganizationRoles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var key: String?
        public var description: String?
        public var permissions: [String]?

        public init(name: String? = nil, key: String? = nil, description: String? = nil, permissions: [String]? = nil) {
            self.name = name
            self.key = key
            self.description = description
            self.permissions = permissions
        }
    }
}
