public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct User: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path {
    public func user(_ userId: String) -> Clerk.Path.User { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User {
    public func get(includeDirectoryData: Bool? = nil) async throws(Clerk.Failure) -> Clerk.User {
        try await self.contract.users.get(userId: self.userId, ClerkContracts1.Users.Request.GetQuery(includeDirectoryData: includeDirectoryData))
    }

    public func update(
        externalId: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        locale: String? = nil,
        timezone: String? = nil,
        primaryEmailAddressId: String? = nil,
        notifyPrimaryEmailAddressChanged: Bool? = nil,
        primaryPhoneNumberId: String? = nil,
        primaryWeb3WalletId: String? = nil,
        username: String? = nil,
        profileImageId: String? = nil,
        password: String? = nil,
        passwordDigest: String? = nil,
        passwordHasher: String? = nil,
        skipPasswordChecks: Bool? = nil,
        signOutOfOtherSessions: Bool? = nil,
        resetDeviceTrust: Bool? = nil,
        resetClientTrust: Bool? = nil,
        totpSecret: String? = nil,
        backupCodes: [String]? = nil,
        deleteSelfEnabled: Bool? = nil,
        createOrganizationEnabled: Bool? = nil,
        legalAcceptedAt: String? = nil,
        skipLegalChecks: Bool? = nil,
        createOrganizationsLimit: Int64? = nil,
        createdAt: String? = nil,
        bypassClientTrust: Bool? = nil,
        appReviewAccount: Bool? = nil
    ) async throws(Clerk.Failure) -> Clerk.User {
        try await self.contract.users.update(
            userId: self.userId,
            ClerkContracts1.Users.Request.Update(
                externalId: externalId,
                firstName: firstName,
                lastName: lastName,
                locale: locale,
                timezone: timezone,
                primaryEmailAddressId: primaryEmailAddressId,
                notifyPrimaryEmailAddressChanged: notifyPrimaryEmailAddressChanged,
                primaryPhoneNumberId: primaryPhoneNumberId,
                primaryWeb3WalletId: primaryWeb3WalletId,
                username: username,
                profileImageId: profileImageId,
                password: password,
                passwordDigest: passwordDigest,
                passwordHasher: passwordHasher,
                skipPasswordChecks: skipPasswordChecks,
                signOutOfOtherSessions: signOutOfOtherSessions,
                resetDeviceTrust: resetDeviceTrust,
                resetClientTrust: resetClientTrust,
                totpSecret: totpSecret,
                backupCodes: backupCodes,
                deleteSelfEnabled: deleteSelfEnabled,
                createOrganizationEnabled: createOrganizationEnabled,
                legalAcceptedAt: legalAcceptedAt,
                skipLegalChecks: skipLegalChecks,
                createOrganizationsLimit: createOrganizationsLimit,
                createdAt: createdAt,
                bypassClientTrust: bypassClientTrust,
                appReviewAccount: appReviewAccount
            )
        )
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.users.delete(userId: self.userId) }

    public func ban() async throws(Clerk.Failure) -> Clerk.User { try await self.contract.users.banUserId(userId: self.userId) }

    public func unban() async throws(Clerk.Failure) -> Clerk.User { try await self.contract.users.unbanUserId(userId: self.userId) }

    public func lock() async throws(Clerk.Failure) -> Clerk.User { try await self.contract.users.lock(userId: self.userId) }

    public func unlock() async throws(Clerk.Failure) -> Clerk.User { try await self.contract.users.unlock(userId: self.userId) }

    public func merge(fromUserId: String, dryRun: Bool? = nil) async throws(Clerk.Failure) -> ClerkContracts1.Users.Reply.Merge {
        try await self.contract.users.merge(userId: self.userId, ClerkContracts1.Users.Request.Merge(fromUserId: fromUserId, dryRun: dryRun))
    }

    public func removePassword(signOutOfOtherSessions: Bool? = nil) async throws(Clerk.Failure) -> Clerk.User {
        try await self.contract.users.removePassword(userId: self.userId, ClerkContracts1.Users.Request.RemovePassword(signOutOfOtherSessions: signOutOfOtherSessions))
    }

    public func verifyPassword(password: String, honorLockout: Bool? = nil) async throws(Clerk.Failure) -> ClerkContracts1.Users.Reply.VerifyPassword {
        try await self.contract.users.verifyPassword(userId: self.userId, ClerkContracts1.Users.Request.VerifyPassword(password: password, honorLockout: honorLockout))
    }

    public func verifyTotp(code: String, honorLockout: Bool? = nil) async throws(Clerk.Failure) -> ClerkContracts1.Users.Reply.VerifyTotp {
        try await self.contract.users.verifyTotp(userId: self.userId, ClerkContracts1.Users.Request.VerifyTotp(code: code, honorLockout: honorLockout))
    }
}
