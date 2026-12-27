import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct OrganizationPermission: Sendable {
        package let contract: ClerkContracts.API
        package let permissionId: String
    }
}

extension Clerk.Path {
    public func organizationPermission(_ permissionId: String) -> Clerk.Path.OrganizationPermission { .init(contract: contract, permissionId: permissionId) }
}

extension Clerk.Path.OrganizationPermission {
    public func get() async throws(Clerk.Failure) -> Clerk.Permission { try await self.contract.organizationPermissions.get(permissionId: self.permissionId) }

    public func update(name: String? = nil, key: String? = nil, description: String? = nil) async throws(Clerk.Failure) -> Clerk.Permission {
        try await self.contract.organizationPermissions.update(permissionId: self.permissionId, ClerkContracts2.OrganizationPermissions.Request.Update(name: name, key: key, description: description))
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.organizationPermissions.delete(permissionId: self.permissionId) }
}
