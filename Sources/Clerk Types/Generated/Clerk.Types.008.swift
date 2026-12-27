public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Clerk.User.Object
        public var hasImage: Bool
        public var publicMetadata: JSON
        public var emailAddresses: [Clerk.EmailAddress]
        public var phoneNumbers: [Clerk.PhoneNumber]
        public var web3Wallets: [Clerk.Web3Wallet]
        public var passkeys: [Clerk.Passkey]
        public var passwordEnabled: Bool
        public var twoFactorEnabled: Bool
        public var totpEnabled: Bool
        public var backupCodeEnabled: Bool
        public var externalAccounts: [Clerk.ExternalAccountWithVerification]
        public var samlAccounts: [Clerk.SAMLAccount]
        public var enterpriseAccounts: [Clerk.EnterpriseAccount]
        public var banned: Bool
        public var locked: Bool
        public var updatedAt: Int64
        public var createdAt: Int64
        public var deleteSelfEnabled: Bool
        public var createOrganizationEnabled: Bool
        public var externalId: String?
        public var primaryEmailAddressId: String?
        public var primaryPhoneNumberId: String?
        public var primaryWeb3WalletId: String?
        public var username: String?
        public var firstName: String?
        public var lastName: String?
        public var locale: String?
        public var timezone: String?
        public var profileImageUrl: String?
        public var imageUrl: String?
        public var privateMetadata: JSON?
        public var unsafeMetadata: JSON?
        public var mfaEnabledAt: Int64?
        public var mfaDisabledAt: Int64?
        public var passwordLastUpdatedAt: Int64?
        public var organizationMemberships: [Clerk.OrganizationMembership]?
        public var lastSignInAt: Int64?
        public var deprovisioned: Bool?
        public var lockoutExpiresInSeconds: Int64?
        public var verificationAttemptsRemaining: Int64?
        public var createOrganizationsLimit: Int64?
        public var lastActiveAt: Int64?
        public var legalAcceptedAt: Int64?
        public var bypassClientTrust: Bool?
        public var appReviewAccount: Bool?
        public var directories: [Clerk.SCIMUserMetadata]?
        public var directory: Clerk.User.Directory?
        public var scim: Clerk.User.Scim?

        public init(
            id: String,
            hasImage: Bool,
            publicMetadata: JSON,
            emailAddresses: [Clerk.EmailAddress],
            phoneNumbers: [Clerk.PhoneNumber],
            web3Wallets: [Clerk.Web3Wallet],
            passkeys: [Clerk.Passkey],
            passwordEnabled: Bool,
            twoFactorEnabled: Bool,
            totpEnabled: Bool,
            backupCodeEnabled: Bool,
            externalAccounts: [Clerk.ExternalAccountWithVerification],
            samlAccounts: [Clerk.SAMLAccount],
            enterpriseAccounts: [Clerk.EnterpriseAccount],
            banned: Bool,
            locked: Bool,
            updatedAt: Int64,
            createdAt: Int64,
            deleteSelfEnabled: Bool,
            createOrganizationEnabled: Bool,
            externalId: String? = nil,
            primaryEmailAddressId: String? = nil,
            primaryPhoneNumberId: String? = nil,
            primaryWeb3WalletId: String? = nil,
            username: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            locale: String? = nil,
            timezone: String? = nil,
            profileImageUrl: String? = nil,
            imageUrl: String? = nil,
            privateMetadata: JSON? = nil,
            unsafeMetadata: JSON? = nil,
            mfaEnabledAt: Int64? = nil,
            mfaDisabledAt: Int64? = nil,
            passwordLastUpdatedAt: Int64? = nil,
            organizationMemberships: [Clerk.OrganizationMembership]? = nil,
            lastSignInAt: Int64? = nil,
            deprovisioned: Bool? = nil,
            lockoutExpiresInSeconds: Int64? = nil,
            verificationAttemptsRemaining: Int64? = nil,
            createOrganizationsLimit: Int64? = nil,
            lastActiveAt: Int64? = nil,
            legalAcceptedAt: Int64? = nil,
            bypassClientTrust: Bool? = nil,
            appReviewAccount: Bool? = nil,
            directories: [Clerk.SCIMUserMetadata]? = nil,
            directory: Clerk.User.Directory? = nil,
            scim: Clerk.User.Scim? = nil
        ) {
            self.id = id
            self.hasImage = hasImage
            self.publicMetadata = publicMetadata
            self.emailAddresses = emailAddresses
            self.phoneNumbers = phoneNumbers
            self.web3Wallets = web3Wallets
            self.passkeys = passkeys
            self.passwordEnabled = passwordEnabled
            self.twoFactorEnabled = twoFactorEnabled
            self.totpEnabled = totpEnabled
            self.backupCodeEnabled = backupCodeEnabled
            self.externalAccounts = externalAccounts
            self.samlAccounts = samlAccounts
            self.enterpriseAccounts = enterpriseAccounts
            self.banned = banned
            self.locked = locked
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.deleteSelfEnabled = deleteSelfEnabled
            self.createOrganizationEnabled = createOrganizationEnabled
            self.externalId = externalId
            self.primaryEmailAddressId = primaryEmailAddressId
            self.primaryPhoneNumberId = primaryPhoneNumberId
            self.primaryWeb3WalletId = primaryWeb3WalletId
            self.username = username
            self.firstName = firstName
            self.lastName = lastName
            self.locale = locale
            self.timezone = timezone
            self.profileImageUrl = profileImageUrl
            self.imageUrl = imageUrl
            self.privateMetadata = privateMetadata
            self.unsafeMetadata = unsafeMetadata
            self.mfaEnabledAt = mfaEnabledAt
            self.mfaDisabledAt = mfaDisabledAt
            self.passwordLastUpdatedAt = passwordLastUpdatedAt
            self.organizationMemberships = organizationMemberships
            self.lastSignInAt = lastSignInAt
            self.deprovisioned = deprovisioned
            self.lockoutExpiresInSeconds = lockoutExpiresInSeconds
            self.verificationAttemptsRemaining = verificationAttemptsRemaining
            self.createOrganizationsLimit = createOrganizationsLimit
            self.lastActiveAt = lastActiveAt
            self.legalAcceptedAt = legalAcceptedAt
            self.bypassClientTrust = bypassClientTrust
            self.appReviewAccount = appReviewAccount
            self.directories = directories
            self.directory = directory
            self.scim = scim
            self.object = .user
        }

        private init(
            id: String,
            object: Clerk.User.Object,
            hasImage: Bool,
            publicMetadata: JSON,
            emailAddresses: [Clerk.EmailAddress],
            phoneNumbers: [Clerk.PhoneNumber],
            web3Wallets: [Clerk.Web3Wallet],
            passkeys: [Clerk.Passkey],
            passwordEnabled: Bool,
            twoFactorEnabled: Bool,
            totpEnabled: Bool,
            backupCodeEnabled: Bool,
            externalAccounts: [Clerk.ExternalAccountWithVerification],
            samlAccounts: [Clerk.SAMLAccount],
            enterpriseAccounts: [Clerk.EnterpriseAccount],
            banned: Bool,
            locked: Bool,
            updatedAt: Int64,
            createdAt: Int64,
            deleteSelfEnabled: Bool,
            createOrganizationEnabled: Bool,
            externalId: String?,
            primaryEmailAddressId: String?,
            primaryPhoneNumberId: String?,
            primaryWeb3WalletId: String?,
            username: String?,
            firstName: String?,
            lastName: String?,
            locale: String?,
            timezone: String?,
            profileImageUrl: String?,
            imageUrl: String?,
            privateMetadata: JSON?,
            unsafeMetadata: JSON?,
            mfaEnabledAt: Int64?,
            mfaDisabledAt: Int64?,
            passwordLastUpdatedAt: Int64?,
            organizationMemberships: [Clerk.OrganizationMembership]?,
            lastSignInAt: Int64?,
            deprovisioned: Bool?,
            lockoutExpiresInSeconds: Int64?,
            verificationAttemptsRemaining: Int64?,
            createOrganizationsLimit: Int64?,
            lastActiveAt: Int64?,
            legalAcceptedAt: Int64?,
            bypassClientTrust: Bool?,
            appReviewAccount: Bool?,
            directories: [Clerk.SCIMUserMetadata]?,
            directory: Clerk.User.Directory?,
            scim: Clerk.User.Scim?
        ) {
            self.id = id
            self.object = object
            self.hasImage = hasImage
            self.publicMetadata = publicMetadata
            self.emailAddresses = emailAddresses
            self.phoneNumbers = phoneNumbers
            self.web3Wallets = web3Wallets
            self.passkeys = passkeys
            self.passwordEnabled = passwordEnabled
            self.twoFactorEnabled = twoFactorEnabled
            self.totpEnabled = totpEnabled
            self.backupCodeEnabled = backupCodeEnabled
            self.externalAccounts = externalAccounts
            self.samlAccounts = samlAccounts
            self.enterpriseAccounts = enterpriseAccounts
            self.banned = banned
            self.locked = locked
            self.updatedAt = updatedAt
            self.createdAt = createdAt
            self.deleteSelfEnabled = deleteSelfEnabled
            self.createOrganizationEnabled = createOrganizationEnabled
            self.externalId = externalId
            self.primaryEmailAddressId = primaryEmailAddressId
            self.primaryPhoneNumberId = primaryPhoneNumberId
            self.primaryWeb3WalletId = primaryWeb3WalletId
            self.username = username
            self.firstName = firstName
            self.lastName = lastName
            self.locale = locale
            self.timezone = timezone
            self.profileImageUrl = profileImageUrl
            self.imageUrl = imageUrl
            self.privateMetadata = privateMetadata
            self.unsafeMetadata = unsafeMetadata
            self.mfaEnabledAt = mfaEnabledAt
            self.mfaDisabledAt = mfaDisabledAt
            self.passwordLastUpdatedAt = passwordLastUpdatedAt
            self.organizationMemberships = organizationMemberships
            self.lastSignInAt = lastSignInAt
            self.deprovisioned = deprovisioned
            self.lockoutExpiresInSeconds = lockoutExpiresInSeconds
            self.verificationAttemptsRemaining = verificationAttemptsRemaining
            self.createOrganizationsLimit = createOrganizationsLimit
            self.lastActiveAt = lastActiveAt
            self.legalAcceptedAt = legalAcceptedAt
            self.bypassClientTrust = bypassClientTrust
            self.appReviewAccount = appReviewAccount
            self.directories = directories
            self.directory = directory
            self.scim = scim
        }
    }
}

extension Clerk.User.Object {
    public var description: String { rawValue }
}

extension Clerk.User.Directory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groups: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var displayName: String

        public init(id: String, displayName: String) {
            self.id = id
            self.displayName = displayName
        }
    }
}

extension Clerk.User.Scim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groups: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var displayName: String

        public init(id: String, displayName: String) {
            self.id = id
            self.displayName = displayName
        }
    }
}

extension Clerk.User {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Clerk.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Directory: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var directoryName: String
        public var provider: String
        public var directoryId: String
        public var directoryEnabled: Bool
        public var enterpriseConnectionId: String?
        public var groups: [Clerk.User.Directory.Groups]?
        public var externalId: String?

        public init(
            id: String,
            directoryName: String,
            provider: String,
            directoryId: String,
            directoryEnabled: Bool,
            enterpriseConnectionId: String? = nil,
            groups: [Clerk.User.Directory.Groups]? = nil,
            externalId: String? = nil
        ) {
            self.id = id
            self.directoryName = directoryName
            self.provider = provider
            self.directoryId = directoryId
            self.directoryEnabled = directoryEnabled
            self.enterpriseConnectionId = enterpriseConnectionId
            self.groups = groups
            self.externalId = externalId
        }
    }
}

extension Clerk.User {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scim: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var directoryName: String
        public var provider: String
        public var directoryId: String
        public var directoryEnabled: Bool
        public var enterpriseConnectionId: String?
        public var groups: [Clerk.User.Scim.Groups]?
        public var externalId: String?

        public init(
            id: String,
            directoryName: String,
            provider: String,
            directoryId: String,
            directoryEnabled: Bool,
            enterpriseConnectionId: String? = nil,
            groups: [Clerk.User.Scim.Groups]? = nil,
            externalId: String? = nil
        ) {
            self.id = id
            self.directoryName = directoryName
            self.provider = provider
            self.directoryId = directoryId
            self.directoryEnabled = directoryEnabled
            self.enterpriseConnectionId = enterpriseConnectionId
            self.groups = groups
            self.externalId = externalId
        }
    }
}
