import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Organization.Invitations {
    public struct Pending: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
    }
}

extension Clerk.Path.Organization.Invitations {
    public var pending: Clerk.Path.Organization.Invitations.Pending { .init(contract: contract, organizationId: organizationId) }
}

extension Clerk.Path.Organization.Invitations.Pending {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> Clerk.OrganizationInvitations {
        try await self.contract.organizations.invitations.pending.list(
            organizationId: self.organizationId,
            ClerkContracts1.Organizations.Invitations.Pending.Request.ListQuery(limit: limit, offset: offset)
        )
    }
}
