public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2.RoleSets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var replace: ClerkContracts2.RoleSets.Roles.Replace { get }
            func add(roleSetKeyOrId: String, _ request: ClerkContracts2.RoleSets.Roles.Request.Add) async throws(Clerk.Failure) -> Clerk.RoleSet
        }
    }
}

extension ClerkContracts2.RoleSets.Roles: HTTP.Interface {}

extension ClerkContracts2.RoleSets.Roles.Add: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/role_sets"
        \.roleSetKeyOrId
        "roles"
        HTTP.Body.json(ClerkContracts2.RoleSets.Roles.Request.Add.self)
    }
}

extension ClerkContracts2.RoleSets.Roles {
    public enum Request {}
}

extension ClerkContracts2.RoleSets.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Add: Hashable, Sendable, JSON.Coded {
        public var roleKeys: [String]
        public var defaultRoleKey: String?
        public var creatorRoleKey: String?

        public init(roleKeys: [String], defaultRoleKey: String? = nil, creatorRoleKey: String? = nil) {
            self.roleKeys = roleKeys
            self.defaultRoleKey = defaultRoleKey
            self.creatorRoleKey = creatorRoleKey
        }
    }
}
