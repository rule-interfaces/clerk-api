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
    public struct RoleSets: RoleSets.Interface, Sendable {
        public protocol Interface {
            var roles: ClerkContracts2.RoleSets.Roles { get }
            func list(_ query: ClerkContracts2.RoleSets.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.RoleSets
            func create(_ request: ClerkContracts2.RoleSets.Request.Create) async throws(Clerk.Failure) -> Clerk.RoleSet
            func get(roleSetKeyOrId: String) async throws(Clerk.Failure) -> Clerk.RoleSet
            func update(roleSetKeyOrId: String, _ request: ClerkContracts2.RoleSets.Request.Update) async throws(Clerk.Failure) -> Clerk.RoleSet
            func replace(roleSetKeyOrId: String, _ request: ClerkContracts2.RoleSets.Request.Replace) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts2.RoleSets: HTTP.Interface {}

extension ClerkContracts2.RoleSets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/role_sets"
        HTTP.Query.form(ClerkContracts2.RoleSets.Request.ListQuery.self)
    }
}

extension ClerkContracts2.RoleSets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/role_sets"
        HTTP.Body.json(ClerkContracts2.RoleSets.Request.Create.self)
    }
}

extension ClerkContracts2.RoleSets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/role_sets"
        \.roleSetKeyOrId
    }
}

extension ClerkContracts2.RoleSets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/role_sets"
        \.roleSetKeyOrId
        HTTP.Body.json(ClerkContracts2.RoleSets.Request.Update.self)
    }
}

extension ClerkContracts2.RoleSets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/role_sets"
        \.roleSetKeyOrId
        "replace"
        HTTP.Body.json(ClerkContracts2.RoleSets.Request.Replace.self)
    }
}

extension ClerkContracts2.RoleSets {
    public enum Request {}
}

extension ClerkContracts2.RoleSets.Request {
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

extension ClerkContracts2.RoleSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var defaultRoleKey: String
        public var creatorRoleKey: String
        public var roles: [String]
        public var key: String?
        public var description: String?
        public var type: ClerkContracts2.RoleSets.Request.Create.TypeValue?

        public init(
            name: String,
            defaultRoleKey: String,
            creatorRoleKey: String,
            roles: [String],
            key: String? = nil,
            description: String? = nil,
            type: ClerkContracts2.RoleSets.Request.Create.TypeValue? = nil
        ) {
            self.name = name
            self.defaultRoleKey = defaultRoleKey
            self.creatorRoleKey = creatorRoleKey
            self.roles = roles
            self.key = key
            self.description = description
            self.type = type
        }
    }
}

extension ClerkContracts2.RoleSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var key: String?
        public var description: String?
        public var type: String?
        public var defaultRoleKey: String?
        public var creatorRoleKey: String?

        public init(name: String? = nil, key: String? = nil, description: String? = nil, type: String? = nil, defaultRoleKey: String? = nil, creatorRoleKey: String? = nil) {
            self.name = name
            self.key = key
            self.description = description
            self.type = type
            self.defaultRoleKey = defaultRoleKey
            self.creatorRoleKey = creatorRoleKey
        }
    }
}

extension ClerkContracts2.RoleSets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var destRoleSetKey: String
        public var reassignmentMappings: [String: String]?

        public init(destRoleSetKey: String, reassignmentMappings: [String: String]? = nil) {
            self.destRoleSetKey = destRoleSetKey
            self.reassignmentMappings = reassignmentMappings
        }
    }
}

extension ClerkContracts2.RoleSets.Request.Create.TypeValue {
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

extension ClerkContracts2.RoleSets.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initial
        case custom
        case other(String)
    }
}
