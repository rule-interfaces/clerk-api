import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.OrganizationRole {
    public struct Permission: Sendable {
        package let contract: ClerkContracts.API
        package let organizationRoleId: String
        package let permissionId: String
    }
}

extension Clerk.Path.OrganizationRole {
    public func permission(_ permissionId: String) -> Clerk.Path.OrganizationRole.Permission { .init(contract: contract, organizationRoleId: organizationRoleId, permissionId: permissionId) }
}

extension Clerk.Path.OrganizationRole.Permission {
    public func assign() async throws(Clerk.Failure) -> Clerk.Role {
        try await self.contract.organizationRoles.permissions.assign(organizationRoleId: self.organizationRoleId, permissionId: self.permissionId)
    }

    public func remove() async throws(Clerk.Failure) -> Clerk.Role {
        try await self.contract.organizationRoles.permissions.remove(organizationRoleId: self.organizationRoleId, permissionId: self.permissionId)
    }
}
