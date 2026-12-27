public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct OrganizationInvitations: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var organizationInvitations: Clerk.Path.OrganizationInvitations { .init(contract: contract) }
}

extension Clerk.Path.OrganizationInvitations {
    public func list(
        orderBy: String? = nil,
        status: ClerkContracts1.OrganizationInvitations.Request.ListQuery.Status? = nil,
        query: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Clerk.Failure) -> Clerk.OrganizationInvitationsWithPublicOrganizationData {
        try await self.contract.organizationInvitations.list(ClerkContracts1.OrganizationInvitations.Request.ListQuery(orderBy: orderBy, status: status, query: query, limit: limit, offset: offset))
    }
}
