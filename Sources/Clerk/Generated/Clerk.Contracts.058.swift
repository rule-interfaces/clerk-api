import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct OrganizationMemberships: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var organizationMemberships: Clerk.Path.OrganizationMemberships { .init(contract: contract) }
}

extension Clerk.Path.OrganizationMemberships {
    public func list(orderBy: String? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> Clerk.OrganizationMemberships {
        try await self.contract.organizationMemberships.list(ClerkContracts2.OrganizationMemberships.Request.ListQuery(orderBy: orderBy, limit: limit, offset: offset))
    }
}
