public import Clerk_Contracts_2
public import Clerk_Types
public import Form

extension Clerk.Path {
    public struct OrganizationDomains: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var organizationDomains: Clerk.Path.OrganizationDomains { .init(contract: contract) }
}

extension Clerk.Path.OrganizationDomains {
    public func list(
        organizationId: String? = nil,
        verified: ClerkContracts2.OrganizationDomains.Request.ListQuery.Verified? = nil,
        enrollmentMode: Clerk.Joined<String>? = nil,
        query: String? = nil,
        domains: [String]? = nil,
        orderBy: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil
    ) async throws(Clerk.Failure) -> Clerk.OrganizationDomains {
        try await self.contract.organizationDomains.list(
            ClerkContracts2.OrganizationDomains.Request.ListQuery(
                organizationId: organizationId,
                verified: verified,
                enrollmentMode: enrollmentMode,
                query: query,
                domains: domains,
                orderBy: orderBy,
                offset: offset,
                limit: limit
            )
        )
    }
}
