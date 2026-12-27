import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct OrganizationRole: Sendable {
        package let contract: ClerkContracts.API
        package let organizationRoleId: String
    }
}

extension Clerk.Path {
    public func organizationRole(_ organizationRoleId: String) -> Clerk.Path.OrganizationRole { .init(contract: contract, organizationRoleId: organizationRoleId) }
}

extension Clerk.Path.OrganizationRole {
    public func get() async throws(Clerk.Failure) -> Clerk.Role { try await self.contract.organizationRoles.get(organizationRoleId: self.organizationRoleId) }

    public func update(name: String? = nil, key: String? = nil, description: String? = nil, permissions: [String]? = nil) async throws(Clerk.Failure) -> Clerk.Role {
        try await self.contract.organizationRoles.update(
            organizationRoleId: self.organizationRoleId,
            ClerkContracts2.OrganizationRoles.Request.Update(name: name, key: key, description: description, permissions: permissions)
        )
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.organizationRoles.delete(organizationRoleId: self.organizationRoleId) }
}
