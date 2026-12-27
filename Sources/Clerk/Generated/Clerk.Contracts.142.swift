import Clerk_Contracts_1
public import Clerk_Types
public import JSON

extension Clerk.Path.Organization {
    public struct Memberships: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
    }
}

extension Clerk.Path.Organization {
    public var memberships: Clerk.Path.Organization.Memberships { .init(contract: contract, organizationId: organizationId) }
}

extension Clerk.Path.Organization.Memberships {
    public func list(
        orderBy: String? = nil,
        userId: [String]? = nil,
        emailAddress: [String]? = nil,
        phoneNumber: [String]? = nil,
        username: [String]? = nil,
        web3Wallet: [String]? = nil,
        role: [String]? = nil,
        query: String? = nil,
        emailAddressQuery: String? = nil,
        phoneNumberQuery: String? = nil,
        usernameQuery: String? = nil,
        nameQuery: String? = nil,
        lastActiveAtBefore: Int64? = nil,
        lastActiveAtAfter: Int64? = nil,
        createdAtBefore: Int64? = nil,
        createdAtAfter: Int64? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Clerk.Failure) -> Clerk.OrganizationMemberships {
        try await self.contract.organizations.memberships.list(
            organizationId: self.organizationId,
            ClerkContracts1.Organizations.Memberships.Request.ListQuery(
                orderBy: orderBy,
                userId: userId,
                emailAddress: emailAddress,
                phoneNumber: phoneNumber,
                username: username,
                web3Wallet: web3Wallet,
                role: role,
                query: query,
                emailAddressQuery: emailAddressQuery,
                phoneNumberQuery: phoneNumberQuery,
                usernameQuery: usernameQuery,
                nameQuery: nameQuery,
                lastActiveAtBefore: lastActiveAtBefore,
                lastActiveAtAfter: lastActiveAtAfter,
                createdAtBefore: createdAtBefore,
                createdAtAfter: createdAtAfter,
                limit: limit,
                offset: offset
            )
        )
    }

    public func create(userId: String, role: String, publicMetadata: JSON? = nil, privateMetadata: JSON? = nil) async throws(Clerk.Failure) -> Clerk.OrganizationMembership {
        try await self.contract.organizations.memberships.create(
            organizationId: self.organizationId,
            ClerkContracts1.Organizations.Memberships.Request.Create(userId: userId, role: role, publicMetadata: publicMetadata, privateMetadata: privateMetadata)
        )
    }
}
