public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct RoleSets: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var roleSets: Clerk.Path.RoleSets { .init(contract: contract) }
}

extension Clerk.Path.RoleSets {
    public func list(query: String? = nil, orderBy: String? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> Clerk.RoleSets {
        try await self.contract.roleSets.list(ClerkContracts2.RoleSets.Request.ListQuery(query: query, orderBy: orderBy, limit: limit, offset: offset))
    }

    public func create(
        name: String,
        defaultRoleKey: String,
        creatorRoleKey: String,
        roles: [String],
        key: String? = nil,
        description: String? = nil,
        type: ClerkContracts2.RoleSets.Request.Create.TypeValue? = nil
    ) async throws(Clerk.Failure) -> Clerk.RoleSet {
        try await self.contract.roleSets.create(
            ClerkContracts2.RoleSets.Request.Create(name: name, defaultRoleKey: defaultRoleKey, creatorRoleKey: creatorRoleKey, roles: roles, key: key, description: description, type: type)
        )
    }
}
