import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct OrganizationPermissions: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var organizationPermissions: Clerk.Path.OrganizationPermissions { .init(contract: contract) }
}

extension Clerk.Path.OrganizationPermissions {
    public func list(query: String? = nil, orderBy: String? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> Clerk.Permissions {
        try await self.contract.organizationPermissions.list(ClerkContracts2.OrganizationPermissions.Request.ListQuery(query: query, orderBy: orderBy, limit: limit, offset: offset))
    }

    public func create(name: String, key: String, description: String? = nil) async throws(Clerk.Failure) -> Clerk.Permission {
        try await self.contract.organizationPermissions.create(ClerkContracts2.OrganizationPermissions.Request.Create(name: name, key: key, description: description))
    }
}
