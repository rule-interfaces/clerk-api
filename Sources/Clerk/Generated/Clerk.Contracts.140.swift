public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Organization.Invitations {
    public struct Bulk: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
    }
}

extension Clerk.Path.Organization.Invitations {
    public var bulk: Clerk.Path.Organization.Invitations.Bulk { .init(contract: contract, organizationId: organizationId) }
}

extension Clerk.Path.Organization.Invitations.Bulk {
    public func create(_ request: [ClerkContracts1.Organizations.Invitations.Bulk.Request.CreateBody]) async throws(Clerk.Failure) -> Clerk.OrganizationInvitations {
        try await self.contract.organizations.invitations.bulk.create(organizationId: self.organizationId, request)
    }
}
