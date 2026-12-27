import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.RoleSet {
    public struct Roles: Sendable {
        package let contract: ClerkContracts.API
        package let roleSetKeyOrId: String
    }
}

extension Clerk.Path.RoleSet {
    public var roles: Clerk.Path.RoleSet.Roles { .init(contract: contract, roleSetKeyOrId: roleSetKeyOrId) }
}

extension Clerk.Path.RoleSet.Roles {
    public func add(roleKeys: [String], defaultRoleKey: String? = nil, creatorRoleKey: String? = nil) async throws(Clerk.Failure) -> Clerk.RoleSet {
        try await self.contract.roleSets.roles.add(
            roleSetKeyOrId: self.roleSetKeyOrId,
            ClerkContracts2.RoleSets.Roles.Request.Add(roleKeys: roleKeys, defaultRoleKey: defaultRoleKey, creatorRoleKey: creatorRoleKey)
        )
    }
}
