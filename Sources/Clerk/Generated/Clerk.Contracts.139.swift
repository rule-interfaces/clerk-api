public import Clerk_Contracts_1
public import Clerk_Types
public import JSON

extension Clerk.Path.Organization {
    public struct Invitations: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
    }
}

extension Clerk.Path.Organization {
    public var invitations: Clerk.Path.Organization.Invitations { .init(contract: contract, organizationId: organizationId) }
}

extension Clerk.Path.Organization.Invitations {
    public func list(
        status: ClerkContracts1.Organizations.Invitations.Request.ListQuery.Status? = nil,
        emailAddress: String? = nil,
        orderBy: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Clerk.Failure) -> Clerk.OrganizationInvitations {
        try await self.contract.organizations.invitations.list(
            organizationId: self.organizationId,
            ClerkContracts1.Organizations.Invitations.Request.ListQuery(status: status, emailAddress: emailAddress, orderBy: orderBy, limit: limit, offset: offset)
        )
    }

    public func create(
        emailAddress: String,
        role: String,
        inviterUserId: String? = nil,
        publicMetadata: JSON? = nil,
        privateMetadata: JSON? = nil,
        redirectUrl: String? = nil,
        expiresInDays: Int64? = nil,
        notify: Bool? = nil
    ) async throws(Clerk.Failure) -> Clerk.OrganizationInvitation {
        try await self.contract.organizations.invitations.create(
            organizationId: self.organizationId,
            ClerkContracts1.Organizations.Invitations.Request.Create(
                emailAddress: emailAddress,
                role: role,
                inviterUserId: inviterUserId,
                publicMetadata: publicMetadata,
                privateMetadata: privateMetadata,
                redirectUrl: redirectUrl,
                expiresInDays: expiresInDays,
                notify: notify
            )
        )
    }
}
