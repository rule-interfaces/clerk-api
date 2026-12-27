import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct OrganizationMemberships: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var organizationMemberships: Clerk.Path.User.OrganizationMemberships { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.OrganizationMemberships {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> Clerk.OrganizationMemberships {
        try await self.contract.users.organizationMemberships.list(userId: self.userId, ClerkContracts1.Users.OrganizationMemberships.Request.ListQuery(limit: limit, offset: offset))
    }
}
