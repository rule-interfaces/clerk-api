import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct OrganizationRoles: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var organizationRoles: Clerk.Path.OrganizationRoles { .init(contract: contract) }
}

extension Clerk.Path.OrganizationRoles {
    public func list(query: String? = nil, orderBy: String? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> Clerk.Roles {
        try await self.contract.organizationRoles.list(ClerkContracts2.OrganizationRoles.Request.ListQuery(query: query, orderBy: orderBy, limit: limit, offset: offset))
    }

    public func create(name: String, key: String, description: String? = nil, permissions: [String]? = nil, includeInInitialRoleSet: Bool? = nil) async throws(Clerk.Failure) -> Clerk.Role {
        try await self.contract.organizationRoles.create(
            ClerkContracts2.OrganizationRoles.Request.Create(name: name, key: key, description: description, permissions: permissions, includeInInitialRoleSet: includeInInitialRoleSet)
        )
    }
}
