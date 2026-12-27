public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct OrganizationInvitations: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var organizationInvitations: Clerk.Path.User.OrganizationInvitations { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.OrganizationInvitations {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        status: ClerkContracts1.Users.OrganizationInvitations.Request.ListQuery.Status? = nil
    ) async throws(Clerk.Failure) -> Clerk.OrganizationInvitationsWithPublicOrganizationData {
        try await self.contract.users.organizationInvitations.list(userId: self.userId, ClerkContracts1.Users.OrganizationInvitations.Request.ListQuery(limit: limit, offset: offset, status: status))
    }
}
