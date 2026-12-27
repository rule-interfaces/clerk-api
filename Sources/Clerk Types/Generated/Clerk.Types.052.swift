public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignUp: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.SignUp.Object
        public var id: String
        public var status: Clerk.SignUp.Status
        public var requiredFields: [String]
        public var optionalFields: [String]
        public var missingFields: [String]
        public var unverifiedFields: [String]
        public var verifications: Clerk.SignUpVerifications
        public var passwordEnabled: Bool
        public var customAction: Bool
        public var abandonAt: Int64
        public var username: String?
        public var emailAddress: String?
        public var phoneNumber: String?
        public var web3Wallet: String?
        public var firstName: String?
        public var lastName: String?
        public var unsafeMetadata: JSON?
        public var publicMetadata: JSON?
        public var externalId: String?
        public var createdSessionId: String?
        public var createdUserId: String?
        public var legalAcceptedAt: Int64?
        public var timezone: String?
        public var locale: String?
        public var externalAccount: JSON?

        public init(
            id: String,
            status: Clerk.SignUp.Status,
            requiredFields: [String],
            optionalFields: [String],
            missingFields: [String],
            unverifiedFields: [String],
            verifications: Clerk.SignUpVerifications,
            passwordEnabled: Bool,
            customAction: Bool,
            abandonAt: Int64,
            username: String? = nil,
            emailAddress: String? = nil,
            phoneNumber: String? = nil,
            web3Wallet: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            unsafeMetadata: JSON? = nil,
            publicMetadata: JSON? = nil,
            externalId: String? = nil,
            createdSessionId: String? = nil,
            createdUserId: String? = nil,
            legalAcceptedAt: Int64? = nil,
            timezone: String? = nil,
            locale: String? = nil,
            externalAccount: JSON? = nil
        ) {
            self.id = id
            self.status = status
            self.requiredFields = requiredFields
            self.optionalFields = optionalFields
            self.missingFields = missingFields
            self.unverifiedFields = unverifiedFields
            self.verifications = verifications
            self.passwordEnabled = passwordEnabled
            self.customAction = customAction
            self.abandonAt = abandonAt
            self.username = username
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.web3Wallet = web3Wallet
            self.firstName = firstName
            self.lastName = lastName
            self.unsafeMetadata = unsafeMetadata
            self.publicMetadata = publicMetadata
            self.externalId = externalId
            self.createdSessionId = createdSessionId
            self.createdUserId = createdUserId
            self.legalAcceptedAt = legalAcceptedAt
            self.timezone = timezone
            self.locale = locale
            self.externalAccount = externalAccount
            self.object = .signUpAttempt
        }

        private init(
            object: Clerk.SignUp.Object,
            id: String,
            status: Clerk.SignUp.Status,
            requiredFields: [String],
            optionalFields: [String],
            missingFields: [String],
            unverifiedFields: [String],
            verifications: Clerk.SignUpVerifications,
            passwordEnabled: Bool,
            customAction: Bool,
            abandonAt: Int64,
            username: String?,
            emailAddress: String?,
            phoneNumber: String?,
            web3Wallet: String?,
            firstName: String?,
            lastName: String?,
            unsafeMetadata: JSON?,
            publicMetadata: JSON?,
            externalId: String?,
            createdSessionId: String?,
            createdUserId: String?,
            legalAcceptedAt: Int64?,
            timezone: String?,
            locale: String?,
            externalAccount: JSON?
        ) {
            self.object = object
            self.id = id
            self.status = status
            self.requiredFields = requiredFields
            self.optionalFields = optionalFields
            self.missingFields = missingFields
            self.unverifiedFields = unverifiedFields
            self.verifications = verifications
            self.passwordEnabled = passwordEnabled
            self.customAction = customAction
            self.abandonAt = abandonAt
            self.username = username
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.web3Wallet = web3Wallet
            self.firstName = firstName
            self.lastName = lastName
            self.unsafeMetadata = unsafeMetadata
            self.publicMetadata = publicMetadata
            self.externalId = externalId
            self.createdSessionId = createdSessionId
            self.createdUserId = createdUserId
            self.legalAcceptedAt = legalAcceptedAt
            self.timezone = timezone
            self.locale = locale
            self.externalAccount = externalAccount
        }
    }
}

extension Clerk.SignUp.Object {
    public var description: String { rawValue }
}

extension Clerk.SignUp.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "missing_requirements": .missingRequirements
            case "complete": .complete
            case "abandoned": .abandoned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .missingRequirements: "missing_requirements"
        case .complete: "complete"
        case .abandoned: "abandoned"
        case .other(let value): value
        }
    }
}

extension Clerk.SignUp {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signUpAttempt = "sign_up_attempt"
    }
}

extension Clerk.SignUp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case missingRequirements
        case complete
        case abandoned
        case other(String)
    }
}
