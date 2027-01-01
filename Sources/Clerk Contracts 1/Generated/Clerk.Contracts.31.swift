public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var emailAddress: ClerkContracts1.Users.EmailAddress { get }
            var phoneNumber: ClerkContracts1.Users.PhoneNumber { get }
            var count: ClerkContracts1.Users.Count { get }
            var ban: ClerkContracts1.Users.Ban { get }
            var unban: ClerkContracts1.Users.Unban { get }
            var profileImage: ClerkContracts1.Users.ProfileImage { get }
            var metadata: ClerkContracts1.Users.Metadata { get }
            var billing: ClerkContracts1.Users.Billing { get }
            var oauthAccessTokens: ClerkContracts1.Users.OauthAccessTokens { get }
            var organizationMemberships: ClerkContracts1.Users.OrganizationMemberships { get }
            var organizationInvitations: ClerkContracts1.Users.OrganizationInvitations { get }
            var mfa: ClerkContracts1.Users.Mfa { get }
            var backupCode: ClerkContracts1.Users.BackupCode { get }
            var passkeys: ClerkContracts1.Users.Passkeys { get }
            var trustedDevices: ClerkContracts1.Users.TrustedDevices { get }
            var biometricCredentials: ClerkContracts1.Users.BiometricCredentials { get }
            var web3Wallets: ClerkContracts1.Users.Web3Wallets { get }
            var totp: ClerkContracts1.Users.Totp { get }
            var externalAccounts: ClerkContracts1.Users.ExternalAccounts { get }
            var password: ClerkContracts1.Users.Password { get }
            func list(_ query: ClerkContracts1.Users.Request.ListQuery) async throws(Clerk.Failure) -> ClerkContracts1.Users.Reply.List
            func create(_ request: ClerkContracts1.Users.Request.Create) async throws(Clerk.Failure) -> Clerk.User
            func get(userId: String, _ query: ClerkContracts1.Users.Request.GetQuery) async throws(Clerk.Failure) -> Clerk.User
            func update(userId: String, _ request: ClerkContracts1.Users.Request.Update) async throws(Clerk.Failure) -> Clerk.User
            func delete(userId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
            func banUserId(userId: String) async throws(Clerk.Failure) -> Clerk.User
            func unbanUserId(userId: String) async throws(Clerk.Failure) -> Clerk.User
            func lock(userId: String) async throws(Clerk.Failure) -> Clerk.User
            func unlock(userId: String) async throws(Clerk.Failure) -> Clerk.User
            func merge(userId: String, _ request: ClerkContracts1.Users.Request.Merge) async throws(Clerk.Failure) -> ClerkContracts1.Users.Reply.Merge
            func removePassword(userId: String, _ request: ClerkContracts1.Users.Request.RemovePassword) async throws(Clerk.Failure) -> Clerk.User
            func verifyPassword(userId: String, _ request: ClerkContracts1.Users.Request.VerifyPassword) async throws(Clerk.Failure) -> ClerkContracts1.Users.Reply.VerifyPassword
            func verifyTotp(userId: String, _ request: ClerkContracts1.Users.Request.VerifyTotp) async throws(Clerk.Failure) -> ClerkContracts1.Users.Reply.VerifyTotp
        }
    }
}

extension ClerkContracts1.Users: HTTP.Interface {}

extension ClerkContracts1.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        HTTP.Query.form(ClerkContracts1.Users.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        HTTP.Body.json(ClerkContracts1.Users.Request.Create.self)
    }
}

extension ClerkContracts1.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/users/count")
        "v1/users"
        \.userId
        HTTP.Query.form(ClerkContracts1.Users.Request.GetQuery.self)
    }
}

extension ClerkContracts1.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/users"
        \.userId
        HTTP.Body.json(ClerkContracts1.Users.Request.Update.self)
    }
}

extension ClerkContracts1.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users"
        \.userId
    }
}

extension ClerkContracts1.Users.BanUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "ban"
    }
}

extension ClerkContracts1.Users.UnbanUserId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "unban"
    }
}

extension ClerkContracts1.Users.Lock: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "lock"
    }
}

extension ClerkContracts1.Users.Unlock: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "unlock"
    }
}

extension ClerkContracts1.Users.Merge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "merge"
        HTTP.Body.json(ClerkContracts1.Users.Request.Merge.self)
    }
}

extension ClerkContracts1.Users.RemovePassword: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "remove_password"
        HTTP.Body.json(ClerkContracts1.Users.Request.RemovePassword.self)
    }
}

extension ClerkContracts1.Users.VerifyPassword: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "verify_password"
        HTTP.Body.json(ClerkContracts1.Users.Request.VerifyPassword.self)
    }
}

extension ClerkContracts1.Users.VerifyTotp: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "verify_totp"
        HTTP.Body.json(ClerkContracts1.Users.Request.VerifyTotp.self)
    }
}

extension ClerkContracts1.Users {
    public enum Request {}
}

extension ClerkContracts1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var emailAddress: [String]?
        public var phoneNumber: [String]?
        public var externalId: [String]?
        public var username: [String]?
        public var web3Wallet: [String]?
        public var userId: [String]?
        public var organizationId: [String]?
        public var query: String?
        public var emailAddressQuery: String?
        public var phoneNumberQuery: String?
        public var usernameQuery: String?
        public var nameQuery: String?
        public var banned: Bool?
        public var lastActiveAtBefore: Int64?
        public var lastActiveAtAfter: Int64?
        public var lastActiveAtSince: Int64?
        public var createdAtBefore: Int64?
        public var createdAtAfter: Int64?
        public var lastSignInAtBefore: Int64?
        public var lastSignInAtAfter: Int64?
        public var provider: String?
        public var providerUserId: [String]?
        public var metadata: [String]?
        public var includeDirectoryData: Bool?
        public var limit: Int64?
        public var offset: Int64?
        public var startingAfter: String?
        public var pagination: ClerkContracts1.Users.Request.ListQuery.Pagination?
        public var endingBefore: String?
        public var remainingCount: ClerkContracts1.Users.Request.ListQuery.RemainingCount?
        public var orderBy: String?

        public init(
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
        ) {
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.externalId = externalId
            self.username = username
            self.web3Wallet = web3Wallet
            self.userId = userId
            self.organizationId = organizationId
            self.query = query
            self.emailAddressQuery = emailAddressQuery
            self.phoneNumberQuery = phoneNumberQuery
            self.usernameQuery = usernameQuery
            self.nameQuery = nameQuery
            self.banned = banned
            self.lastActiveAtBefore = lastActiveAtBefore
            self.lastActiveAtAfter = lastActiveAtAfter
            self.lastActiveAtSince = lastActiveAtSince
            self.createdAtBefore = createdAtBefore
            self.createdAtAfter = createdAtAfter
            self.lastSignInAtBefore = lastSignInAtBefore
            self.lastSignInAtAfter = lastSignInAtAfter
            self.provider = provider
            self.providerUserId = providerUserId
            self.metadata = metadata
            self.includeDirectoryData = includeDirectoryData
            self.limit = limit
            self.offset = offset
            self.startingAfter = startingAfter
            self.pagination = pagination
            self.endingBefore = endingBefore
            self.remainingCount = remainingCount
            self.orderBy = orderBy
        }
    }
}

extension ClerkContracts1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var externalId: String?
        public var firstName: String?
        public var lastName: String?
        public var locale: String?
        public var timezone: String?
        public var emailAddress: [String]?
        public var emailAddressIdentificationStatus: [ClerkContracts1.Users.Request.Create.EmailAddressIdentificationStatus]?
        public var phoneNumber: [String]?
        public var phoneNumberIdentificationStatus: [ClerkContracts1.Users.Request.Create.PhoneNumberIdentificationStatus]?
        public var web3Wallet: [String]?
        public var username: String?
        public var password: String?
        public var passwordDigest: String?
        public var passwordHasher: String?
        public var skipPasswordChecks: Bool?
        public var skipPasswordRequirement: Bool?
        public var skipRestrictionChecks: Bool?
        public var totpSecret: String?
        public var backupCodes: [String]?
        public var publicMetadata: JSON?
        public var privateMetadata: JSON?
        public var unsafeMetadata: JSON?
        public var deleteSelfEnabled: Bool?
        public var legalAcceptedAt: String?
        public var skipLegalChecks: Bool?
        public var skipUserRequirement: Bool?
        public var createOrganizationEnabled: Bool?
        public var createOrganizationsLimit: Int64?
        public var createdAt: String?
        public var bypassClientTrust: Bool?
        public var appReviewAccount: Bool?
        public var banned: Bool?
        public var locked: Bool?

        public init(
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
        ) {
            self.externalId = externalId
            self.firstName = firstName
            self.lastName = lastName
            self.locale = locale
            self.timezone = timezone
            self.emailAddress = emailAddress
            self.emailAddressIdentificationStatus = emailAddressIdentificationStatus
            self.phoneNumber = phoneNumber
            self.phoneNumberIdentificationStatus = phoneNumberIdentificationStatus
            self.web3Wallet = web3Wallet
            self.username = username
            self.password = password
            self.passwordDigest = passwordDigest
            self.passwordHasher = passwordHasher
            self.skipPasswordChecks = skipPasswordChecks
            self.skipPasswordRequirement = skipPasswordRequirement
            self.skipRestrictionChecks = skipRestrictionChecks
            self.totpSecret = totpSecret
            self.backupCodes = backupCodes
            self.publicMetadata = publicMetadata
            self.privateMetadata = privateMetadata
            self.unsafeMetadata = unsafeMetadata
            self.deleteSelfEnabled = deleteSelfEnabled
            self.legalAcceptedAt = legalAcceptedAt
            self.skipLegalChecks = skipLegalChecks
            self.skipUserRequirement = skipUserRequirement
            self.createOrganizationEnabled = createOrganizationEnabled
            self.createOrganizationsLimit = createOrganizationsLimit
            self.createdAt = createdAt
            self.bypassClientTrust = bypassClientTrust
            self.appReviewAccount = appReviewAccount
            self.banned = banned
            self.locked = locked
        }
    }
}

extension ClerkContracts1.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeDirectoryData: Bool?

        public init(includeDirectoryData: Bool? = nil) {
            self.includeDirectoryData = includeDirectoryData
        }
    }
}

extension ClerkContracts1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var externalId: String?
        public var firstName: String?
        public var lastName: String?
        public var locale: String?
        public var timezone: String?
        public var primaryEmailAddressId: String?
        public var notifyPrimaryEmailAddressChanged: Bool?
        public var primaryPhoneNumberId: String?
        public var primaryWeb3WalletId: String?
        public var username: String?
        public var profileImageId: String?
        public var password: String?
        public var passwordDigest: String?
        public var passwordHasher: String?
        public var skipPasswordChecks: Bool?
        public var signOutOfOtherSessions: Bool?
        public var resetDeviceTrust: Bool?
        public var resetClientTrust: Bool?
        public var totpSecret: String?
        public var backupCodes: [String]?
        public var deleteSelfEnabled: Bool?
        public var createOrganizationEnabled: Bool?
        public var legalAcceptedAt: String?
        public var skipLegalChecks: Bool?
        public var createOrganizationsLimit: Int64?
        public var createdAt: String?
        public var bypassClientTrust: Bool?
        public var appReviewAccount: Bool?

        public init(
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
        ) {
            self.externalId = externalId
            self.firstName = firstName
            self.lastName = lastName
            self.locale = locale
            self.timezone = timezone
            self.primaryEmailAddressId = primaryEmailAddressId
            self.notifyPrimaryEmailAddressChanged = notifyPrimaryEmailAddressChanged
            self.primaryPhoneNumberId = primaryPhoneNumberId
            self.primaryWeb3WalletId = primaryWeb3WalletId
            self.username = username
            self.profileImageId = profileImageId
            self.password = password
            self.passwordDigest = passwordDigest
            self.passwordHasher = passwordHasher
            self.skipPasswordChecks = skipPasswordChecks
            self.signOutOfOtherSessions = signOutOfOtherSessions
            self.resetDeviceTrust = resetDeviceTrust
            self.resetClientTrust = resetClientTrust
            self.totpSecret = totpSecret
            self.backupCodes = backupCodes
            self.deleteSelfEnabled = deleteSelfEnabled
            self.createOrganizationEnabled = createOrganizationEnabled
            self.legalAcceptedAt = legalAcceptedAt
            self.skipLegalChecks = skipLegalChecks
            self.createOrganizationsLimit = createOrganizationsLimit
            self.createdAt = createdAt
            self.bypassClientTrust = bypassClientTrust
            self.appReviewAccount = appReviewAccount
        }
    }
}

extension ClerkContracts1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merge: Hashable, Sendable, JSON.Coded {
        public var fromUserId: String
        public var dryRun: Bool?

        public init(fromUserId: String, dryRun: Bool? = nil) {
            self.fromUserId = fromUserId
            self.dryRun = dryRun
        }
    }
}

extension ClerkContracts1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RemovePassword: Hashable, Sendable, JSON.Coded {
        public var signOutOfOtherSessions: Bool?

        public init(signOutOfOtherSessions: Bool? = nil) {
            self.signOutOfOtherSessions = signOutOfOtherSessions
        }
    }
}

extension ClerkContracts1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyPassword: Hashable, Sendable, JSON.Coded {
        public var password: String
        public var honorLockout: Bool?

        public init(password: String, honorLockout: Bool? = nil) {
            self.password = password
            self.honorLockout = honorLockout
        }
    }
}

extension ClerkContracts1.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyTotp: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var honorLockout: Bool?

        public init(code: String, honorLockout: Bool? = nil) {
            self.code = code
            self.honorLockout = honorLockout
        }
    }
}

extension ClerkContracts1.Users {
    public enum Reply {}
}

extension ClerkContracts1.Users.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case list([Clerk.User])
        indirect case userCursorPage(Clerk.UserCursorPage)
        case other(JSON)
    }
}

extension ClerkContracts1.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Merge: Hashable, Sendable, JSON.Coded {
        public var user: Clerk.User
        public var deletedUser: Clerk.User

        @inline(never)
        public init(user: Clerk.User, deletedUser: Clerk.User) {
            self.user = user
            self.deletedUser = deletedUser
        }
    }
}

extension ClerkContracts1.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyPassword: Hashable, Sendable, JSON.Coded {
        public var verified: Bool?

        public init(verified: Bool? = nil) {
            self.verified = verified
        }
    }
}

extension ClerkContracts1.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerifyTotp: Hashable, Sendable, JSON.Coded {
        public var verified: Bool?
        public var codeType: ClerkContracts1.Users.Reply.VerifyTotp.CodeType?

        public init(verified: Bool? = nil, codeType: ClerkContracts1.Users.Reply.VerifyTotp.CodeType? = nil) {
            self.verified = verified
            self.codeType = codeType
        }
    }
}

extension ClerkContracts1.Users.Request.ListQuery.Pagination {
    public var description: String { rawValue }
}

extension ClerkContracts1.Users.Request.ListQuery.RemainingCount {
    public var description: String { rawValue }
}

extension ClerkContracts1.Users.Request.ListQuery {
    public enum Pagination: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offset
        case cursor
    }
}

extension ClerkContracts1.Users.Request.ListQuery {
    public enum RemainingCount: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _100 = "100"
        case _1000 = "1000"
        case _10000 = "10000"
        case exact
    }
}

extension ClerkContracts1.Users.Reply.List {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Clerk.has(json, ["data", "cursor"]) { return .userCursorPage(try Clerk.UserCursorPage.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Clerk.User.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(Clerk.User.coder).json(value)
                case .userCursorPage(let value): try Clerk.UserCursorPage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ClerkContracts1.Users.Request.Create.EmailAddressIdentificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verified": .verified
            case "reserved": .reserved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verified: "verified"
        case .reserved: "reserved"
        case .other(let value): value
        }
    }
}

extension ClerkContracts1.Users.Request.Create.PhoneNumberIdentificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verified": .verified
            case "reserved": .reserved
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verified: "verified"
        case .reserved: "reserved"
        case .other(let value): value
        }
    }
}

extension ClerkContracts1.Users.Request.Create {
    public enum EmailAddressIdentificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verified
        case reserved
        case other(String)
    }
}

extension ClerkContracts1.Users.Request.Create {
    public enum PhoneNumberIdentificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verified
        case reserved
        case other(String)
    }
}

extension ClerkContracts1.Users.Reply.VerifyTotp.CodeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "totp": .totp
            case "backup_code": .backupCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .totp: "totp"
        case .backupCode: "backup_code"
        case .other(let value): value
        }
    }
}

extension ClerkContracts1.Users.Reply.VerifyTotp {
    public enum CodeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case totp
        case backupCode
        case other(String)
    }
}
