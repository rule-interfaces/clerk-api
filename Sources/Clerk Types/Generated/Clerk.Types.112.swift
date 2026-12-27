public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Clerk.SAMLAccount.Object
        public var provider: String
        public var active: Bool
        public var emailAddress: String
        public var firstName: String?
        public var lastName: String?
        public var providerUserId: String?
        public var lastAuthenticatedAt: Int64?
        public var publicMetadata: JSON?
        public var verification: Clerk.SAMLAccount.Verification?
        public var samlConnection: Clerk.SAMLAccountConnection?

        public init(
            id: String,
            provider: String,
            active: Bool,
            emailAddress: String,
            firstName: String? = nil,
            lastName: String? = nil,
            providerUserId: String? = nil,
            lastAuthenticatedAt: Int64? = nil,
            publicMetadata: JSON? = nil,
            verification: Clerk.SAMLAccount.Verification? = nil,
            samlConnection: Clerk.SAMLAccountConnection? = nil
        ) {
            self.id = id
            self.provider = provider
            self.active = active
            self.emailAddress = emailAddress
            self.firstName = firstName
            self.lastName = lastName
            self.providerUserId = providerUserId
            self.lastAuthenticatedAt = lastAuthenticatedAt
            self.publicMetadata = publicMetadata
            self.verification = verification
            self.samlConnection = samlConnection
            self.object = .samlAccount
        }

        private init(
            id: String,
            object: Clerk.SAMLAccount.Object,
            provider: String,
            active: Bool,
            emailAddress: String,
            firstName: String?,
            lastName: String?,
            providerUserId: String?,
            lastAuthenticatedAt: Int64?,
            publicMetadata: JSON?,
            verification: Clerk.SAMLAccount.Verification?,
            samlConnection: Clerk.SAMLAccountConnection?
        ) {
            self.id = id
            self.object = object
            self.provider = provider
            self.active = active
            self.emailAddress = emailAddress
            self.firstName = firstName
            self.lastName = lastName
            self.providerUserId = providerUserId
            self.lastAuthenticatedAt = lastAuthenticatedAt
            self.publicMetadata = publicMetadata
            self.verification = verification
            self.samlConnection = samlConnection
        }
    }
}

extension Clerk.SAMLAccount.Object {
    public var description: String { rawValue }
}

extension Clerk.SAMLAccount.Verification {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["strategy"] == .string("saml") { return .verificationSaml(try Clerk.VerificationSaml.coder.parse(json: json)) }
                if json.isObject && json["strategy"] == .string("ticket") { return .verificationTicket(try Clerk.VerificationTicket.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .verificationSaml(let value): try Clerk.VerificationSaml.coder.json(value)
                case .verificationTicket(let value): try Clerk.VerificationTicket.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Clerk.SAMLAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case samlAccount = "saml_account"
    }
}

extension Clerk.SAMLAccount {
    public enum Verification: Hashable, Sendable, JSON.Coded {
        indirect case verificationSaml(Clerk.VerificationSaml)
        indirect case verificationTicket(Clerk.VerificationTicket)
        case other(JSON)
    }
}
