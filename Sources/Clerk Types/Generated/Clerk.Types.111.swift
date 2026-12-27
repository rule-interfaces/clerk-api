public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalAccountWithVerification: Hashable, Sendable, JSON.Coded {
        public var object: Clerk.ExternalAccountWithVerification.Object
        public var id: String
        public var provider: String
        public var identificationId: String
        public var providerUserId: String
        public var approvedScopes: String
        public var emailAddress: String
        public var firstName: String
        public var lastName: String
        public var publicMetadata: JSON
        public var createdAt: Int64
        public var updatedAt: Int64
        public var emailAddressVerified: Bool?
        public var avatarUrl: String?
        public var imageUrl: String?
        public var username: String?
        public var phoneNumber: String?
        public var label: String?
        public var verification: Clerk.ExternalAccountWithVerification.Verification?
        @Rest
        public var additional: [String: JSON]

        public init(
            object: Clerk.ExternalAccountWithVerification.Object,
            id: String,
            provider: String,
            identificationId: String,
            providerUserId: String,
            approvedScopes: String,
            emailAddress: String,
            firstName: String,
            lastName: String,
            publicMetadata: JSON,
            createdAt: Int64,
            updatedAt: Int64,
            emailAddressVerified: Bool? = nil,
            avatarUrl: String? = nil,
            imageUrl: String? = nil,
            username: String? = nil,
            phoneNumber: String? = nil,
            label: String? = nil,
            verification: Clerk.ExternalAccountWithVerification.Verification? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.object = object
            self.id = id
            self.provider = provider
            self.identificationId = identificationId
            self.providerUserId = providerUserId
            self.approvedScopes = approvedScopes
            self.emailAddress = emailAddress
            self.firstName = firstName
            self.lastName = lastName
            self.publicMetadata = publicMetadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.emailAddressVerified = emailAddressVerified
            self.avatarUrl = avatarUrl
            self.imageUrl = imageUrl
            self.username = username
            self.phoneNumber = phoneNumber
            self.label = label
            self.verification = verification
            self.additional = additional
        }
    }
}

extension Clerk.ExternalAccountWithVerification.Object {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "external_account": .externalAccount
            case "facebook_account": .facebookAccount
            case "google_account": .googleAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .externalAccount: "external_account"
        case .facebookAccount: "facebook_account"
        case .googleAccount: "google_account"
        case .other(let value): value
        }
    }
}

extension Clerk.ExternalAccountWithVerification.Verification {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["strategy"] == .string("google_one_tap") { return .verificationGoogleOneTap(try Clerk.VerificationGoogleOneTap.coder.parse(json: json)) }
                if json.isObject && Clerk.has(json, ["status", "strategy", "expire_at"]) { return .verificationOauth(try Clerk.VerificationOauth.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .verificationOauth(let value): try Clerk.VerificationOauth.coder.json(value)
                case .verificationGoogleOneTap(let value): try Clerk.VerificationGoogleOneTap.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Clerk.ExternalAccountWithVerification {
    public enum Object: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case externalAccount
        case facebookAccount
        case googleAccount
        case other(String)
    }
}

extension Clerk.ExternalAccountWithVerification {
    public enum Verification: Hashable, Sendable, JSON.Coded {
        indirect case verificationOauth(Clerk.VerificationOauth)
        indirect case verificationGoogleOneTap(Clerk.VerificationGoogleOneTap)
        case other(JSON)
    }
}
