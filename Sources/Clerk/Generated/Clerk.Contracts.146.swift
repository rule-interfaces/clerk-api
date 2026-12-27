import Clerk_Contracts_1
public import Clerk_Types
public import JSON

extension Clerk.Path.Organization.Membership {
    public struct Metadata: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
        package let userId: String
    }
}

extension Clerk.Path.Organization.Membership {
    public var metadata: Clerk.Path.Organization.Membership.Metadata { .init(contract: contract, organizationId: organizationId, userId: userId) }
}

extension Clerk.Path.Organization.Membership.Metadata {
    public func update(publicMetadata: JSON? = nil, privateMetadata: JSON? = nil) async throws(Clerk.Failure) -> Clerk.OrganizationMembership {
        try await self.contract.organizations.memberships.metadata.update(
            organizationId: self.organizationId,
            userId: self.userId,
            ClerkContracts1.Organizations.Memberships.Metadata.Request.Update(publicMetadata: publicMetadata, privateMetadata: privateMetadata)
        )
    }
}
