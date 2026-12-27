public import Clerk_Contracts_1
public import Clerk_Types
public import JSON

extension Clerk.Path {
    public struct Users: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var users: Clerk.Path.Users { .init(contract: contract) }
}

extension Clerk.Path.Users {
    public func list(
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
        providerUserId: [String]? = nil,
        metadata: [String]? = nil,
        includeDirectoryData: Bool? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        startingAfter: String? = nil,
        pagination: ClerkContracts1.Users.Request.ListQuery.Pagination? = nil,
        endingBefore: String? = nil,
        remainingCount: ClerkContracts1.Users.Request.ListQuery.RemainingCount? = nil,
        orderBy: String? = nil
    ) async throws(Clerk.Failure) -> ClerkContracts1.Users.Reply.List {
        try await self.contract.users.list(
            ClerkContracts1.Users.Request.ListQuery(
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
                providerUserId: providerUserId,
                metadata: metadata,
                includeDirectoryData: includeDirectoryData,
                limit: limit,
                offset: offset,
                startingAfter: startingAfter,
                pagination: pagination,
                endingBefore: endingBefore,
                remainingCount: remainingCount,
                orderBy: orderBy
            )
        )
    }

    public func create(
        externalId: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        locale: String? = nil,
        timezone: String? = nil,
        emailAddress: [String]? = nil,
        emailAddressIdentificationStatus: [ClerkContracts1.Users.Request.Create.EmailAddressIdentificationStatus]? = nil,
        phoneNumber: [String]? = nil,
        phoneNumberIdentificationStatus: [ClerkContracts1.Users.Request.Create.PhoneNumberIdentificationStatus]? = nil,
        web3Wallet: [String]? = nil,
        username: String? = nil,
        password: String? = nil,
        passwordDigest: String? = nil,
        passwordHasher: String? = nil,
        skipPasswordChecks: Bool? = nil,
        skipPasswordRequirement: Bool? = nil,
        skipRestrictionChecks: Bool? = nil,
        totpSecret: String? = nil,
        backupCodes: [String]? = nil,
        publicMetadata: JSON? = nil,
        privateMetadata: JSON? = nil,
        unsafeMetadata: JSON? = nil,
        deleteSelfEnabled: Bool? = nil,
        legalAcceptedAt: String? = nil,
        skipLegalChecks: Bool? = nil,
        skipUserRequirement: Bool? = nil,
        createOrganizationEnabled: Bool? = nil,
        createOrganizationsLimit: Int64? = nil,
        createdAt: String? = nil,
        bypassClientTrust: Bool? = nil,
        appReviewAccount: Bool? = nil,
        banned: Bool? = nil,
        locked: Bool? = nil
    ) async throws(Clerk.Failure) -> Clerk.User {
        try await self.contract.users.create(
            ClerkContracts1.Users.Request.Create(
                externalId: externalId,
                firstName: firstName,
                lastName: lastName,
                locale: locale,
                timezone: timezone,
                emailAddress: emailAddress,
                emailAddressIdentificationStatus: emailAddressIdentificationStatus,
                phoneNumber: phoneNumber,
                phoneNumberIdentificationStatus: phoneNumberIdentificationStatus,
                web3Wallet: web3Wallet,
                username: username,
                password: password,
                passwordDigest: passwordDigest,
                passwordHasher: passwordHasher,
                skipPasswordChecks: skipPasswordChecks,
                skipPasswordRequirement: skipPasswordRequirement,
                skipRestrictionChecks: skipRestrictionChecks,
                totpSecret: totpSecret,
                backupCodes: backupCodes,
                publicMetadata: publicMetadata,
                privateMetadata: privateMetadata,
                unsafeMetadata: unsafeMetadata,
                deleteSelfEnabled: deleteSelfEnabled,
                legalAcceptedAt: legalAcceptedAt,
                skipLegalChecks: skipLegalChecks,
                skipUserRequirement: skipUserRequirement,
                createOrganizationEnabled: createOrganizationEnabled,
                createOrganizationsLimit: createOrganizationsLimit,
                createdAt: createdAt,
                bypassClientTrust: bypassClientTrust,
                appReviewAccount: appReviewAccount,
                banned: banned,
                locked: locked
            )
        )
    }
}
