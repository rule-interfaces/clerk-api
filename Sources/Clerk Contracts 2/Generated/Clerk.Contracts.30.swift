public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2.RoleSets.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Replace: Replace.Interface, Sendable {
        public protocol Interface {
            func create(roleSetKeyOrId: String, _ request: ClerkContracts2.RoleSets.Roles.Replace.Request.Create) async throws(Clerk.Failure) -> Clerk.RoleSet
        }
    }
}

extension ClerkContracts2.RoleSets.Roles.Replace: HTTP.Interface {}

extension ClerkContracts2.RoleSets.Roles.Replace.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/role_sets"
        \.roleSetKeyOrId
        "roles/replace"
        HTTP.Body.json(ClerkContracts2.RoleSets.Roles.Replace.Request.Create.self)
    }
}

extension ClerkContracts2.RoleSets.Roles.Replace {
    public enum Request {}
}

extension ClerkContracts2.RoleSets.Roles.Replace.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var roleKey: String
        public var toRoleKey: String

        public init(roleKey: String, toRoleKey: String) {
            self.roleKey = roleKey
            self.toRoleKey = toRoleKey
        }
    }
}
