import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Users {
    public struct Count: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Users {
    public var count: Clerk.Path.Users.Count { .init(contract: contract) }
}

extension Clerk.Path.Users.Count {
    public func get(
        emailAddress: [String]? = nil,
        phoneNumber: [String]? = nil,
        externalId: [String]? = nil,
        username: [String]? = nil,
        web3Wallet: [String]? = nil,
        userId: [String]? = nil,
        organizationId: [String]? = nil,
        query: String? = nil,
        emailAddressQuery: String? = nil,
        phoneNumberQuery: String? = nil,
        usernameQuery: String? = nil,
        nameQuery: String? = nil,
        banned: Bool? = nil,
        lastActiveAtBefore: Int64? = nil,
        lastActiveAtAfter: Int64? = nil,
        lastActiveAtSince: Int64? = nil,
        createdAtBefore: Int64? = nil,
        createdAtAfter: Int64? = nil,
        lastSignInAtBefore: Int64? = nil,
        lastSignInAtAfter: Int64? = nil,
        provider: String? = nil,
        providerUserId: [String]? = nil
    ) async throws(Clerk.Failure) -> Clerk.TotalCount {
        try await self.contract.users.count.get(
            ClerkContracts1.Users.Count.Request.GetQuery(
                emailAddress: emailAddress,
                phoneNumber: phoneNumber,
                externalId: externalId,
                username: username,
                web3Wallet: web3Wallet,
                userId: userId,
                organizationId: organizationId,
                query: query,
                emailAddressQuery: emailAddressQuery,
                phoneNumberQuery: phoneNumberQuery,
                usernameQuery: usernameQuery,
                nameQuery: nameQuery,
                banned: banned,
                lastActiveAtBefore: lastActiveAtBefore,
                lastActiveAtAfter: lastActiveAtAfter,
                lastActiveAtSince: lastActiveAtSince,
                createdAtBefore: createdAtBefore,
                createdAtAfter: createdAtAfter,
                lastSignInAtBefore: lastSignInAtBefore,
                lastSignInAtAfter: lastSignInAtAfter,
                provider: provider,
                providerUserId: providerUserId
            )
        )
    }
}
