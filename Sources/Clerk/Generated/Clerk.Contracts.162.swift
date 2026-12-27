import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct RoleSet: Sendable {
        package let contract: ClerkContracts.API
        package let roleSetKeyOrId: String
    }
}

extension Clerk.Path {
    public func roleSet(_ roleSetKeyOrId: String) -> Clerk.Path.RoleSet { .init(contract: contract, roleSetKeyOrId: roleSetKeyOrId) }
}

extension Clerk.Path.RoleSet {
    public func get() async throws(Clerk.Failure) -> Clerk.RoleSet { try await self.contract.roleSets.get(roleSetKeyOrId: self.roleSetKeyOrId) }

    public func update(
        name: String? = nil,
        key: String? = nil,
        description: String? = nil,
        type: String? = nil,
        defaultRoleKey: String? = nil,
        creatorRoleKey: String? = nil
    ) async throws(Clerk.Failure) -> Clerk.RoleSet {
        try await self.contract.roleSets.update(
            roleSetKeyOrId: self.roleSetKeyOrId,
            ClerkContracts2.RoleSets.Request.Update(name: name, key: key, description: description, type: type, defaultRoleKey: defaultRoleKey, creatorRoleKey: creatorRoleKey)
        )
    }

    public func replace(destRoleSetKey: String, reassignmentMappings: [String: String]? = nil) async throws(Clerk.Failure) -> Clerk.DeletedObject {
        try await self.contract.roleSets.replace(
            roleSetKeyOrId: self.roleSetKeyOrId,
            ClerkContracts2.RoleSets.Request.Replace(destRoleSetKey: destRoleSetKey, reassignmentMappings: reassignmentMappings)
        )
    }
}
