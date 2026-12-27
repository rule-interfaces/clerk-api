import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Organization {
    public struct Membership: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
        package let userId: String
    }
}

extension Clerk.Path.Organization {
    public func membership(_ userId: String) -> Clerk.Path.Organization.Membership { .init(contract: contract, organizationId: organizationId, userId: userId) }
}

extension Clerk.Path.Organization.Membership {
    public func update(role: String) async throws(Clerk.Failure) -> Clerk.OrganizationMembership {
        try await self.contract.organizations.memberships.update(organizationId: self.organizationId, userId: self.userId, ClerkContracts1.Organizations.Memberships.Request.Update(role: role))
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.OrganizationMembership {
        try await self.contract.organizations.memberships.delete(organizationId: self.organizationId, userId: self.userId)
    }
}
