public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts2.OrganizationRoles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func assign(organizationRoleId: String, permissionId: String) async throws(Clerk.Failure) -> Clerk.Role
            func remove(organizationRoleId: String, permissionId: String) async throws(Clerk.Failure) -> Clerk.Role
        }
    }
}

extension ClerkContracts2.OrganizationRoles.Permissions: HTTP.Interface {}

extension ClerkContracts2.OrganizationRoles.Permissions.Assign: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organization_roles"
        \.organizationRoleId
        "permissions"
        \.permissionId
    }
}

extension ClerkContracts2.OrganizationRoles.Permissions.Remove: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organization_roles"
        \.organizationRoleId
        "permissions"
        \.permissionId
    }
}
