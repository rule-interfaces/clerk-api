import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Organization {
    public struct Invitation: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
        package let invitationId: String
    }
}

extension Clerk.Path.Organization {
    public func invitation(_ invitationId: String) -> Clerk.Path.Organization.Invitation { .init(contract: contract, organizationId: organizationId, invitationId: invitationId) }
}

extension Clerk.Path.Organization.Invitation {
    public func get() async throws(Clerk.Failure) -> Clerk.OrganizationInvitation {
        try await self.contract.organizations.invitations.get(organizationId: self.organizationId, invitationId: self.invitationId)
    }

    public func revoke(requestingUserId: String? = nil) async throws(Clerk.Failure) -> Clerk.OrganizationInvitation {
        try await self.contract.organizations.invitations.revoke(
            organizationId: self.organizationId,
            invitationId: self.invitationId,
            ClerkContracts1.Organizations.Invitations.Request.Revoke(requestingUserId: requestingUserId)
        )
    }
}
