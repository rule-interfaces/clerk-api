import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.RoleSet.Roles {
    public struct Replace: Sendable {
        package let contract: ClerkContracts.API
        package let roleSetKeyOrId: String
    }
}

extension Clerk.Path.RoleSet.Roles {
    public var replace: Clerk.Path.RoleSet.Roles.Replace { .init(contract: contract, roleSetKeyOrId: roleSetKeyOrId) }
}

extension Clerk.Path.RoleSet.Roles.Replace {
    public func create(roleKey: String, toRoleKey: String) async throws(Clerk.Failure) -> Clerk.RoleSet {
        try await self.contract.roleSets.roles.replace.create(roleSetKeyOrId: self.roleSetKeyOrId, ClerkContracts2.RoleSets.Roles.Replace.Request.Create(roleKey: roleKey, toRoleKey: toRoleKey))
    }
}
