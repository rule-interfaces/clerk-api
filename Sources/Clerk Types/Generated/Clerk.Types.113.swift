public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseAccount: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: Clerk.EnterpriseAccount.Object
        public var provider: String
        public var active: Bool
        public var emailAddress: String
        public var `protocol`: Clerk.EnterpriseAccount.ProtocolValue?
        public var firstName: String?
        public var lastName: String?
        public var providerUserId: String?
        public var enterpriseConnectionId: String?
        public var publicMetadata: JSON?
        public var verification: Clerk.EnterpriseAccount.Verification?
        public var enterpriseConnection: Clerk.EnterpriseAccountConnection?
        public var lastAuthenticatedAt: Int64?

        public init(
            id: String,
            provider: String,
            active: Bool,
            emailAddress: String,
            protocol: Clerk.EnterpriseAccount.ProtocolValue? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            providerUserId: String? = nil,
            enterpriseConnectionId: String? = nil,
            publicMetadata: JSON? = nil,
            verification: Clerk.EnterpriseAccount.Verification? = nil,
            enterpriseConnection: Clerk.EnterpriseAccountConnection? = nil,
            lastAuthenticatedAt: Int64? = nil
        ) {
            self.id = id
            self.provider = provider
            self.active = active
            self.emailAddress = emailAddress
            self.`protocol` = `protocol`
            self.firstName = firstName
            self.lastName = lastName
            self.providerUserId = providerUserId
            self.enterpriseConnectionId = enterpriseConnectionId
            self.publicMetadata = publicMetadata
            self.verification = verification
            self.enterpriseConnection = enterpriseConnection
            self.lastAuthenticatedAt = lastAuthenticatedAt
            self.object = .enterpriseAccount
        }

        private init(
            id: String,
            object: Clerk.EnterpriseAccount.Object,
            provider: String,
            active: Bool,
            emailAddress: String,
            protocol: Clerk.EnterpriseAccount.ProtocolValue?,
            firstName: String?,
            lastName: String?,
            providerUserId: String?,
            enterpriseConnectionId: String?,
            publicMetadata: JSON?,
            verification: Clerk.EnterpriseAccount.Verification?,
            enterpriseConnection: Clerk.EnterpriseAccountConnection?,
            lastAuthenticatedAt: Int64?
        ) {
            self.id = id
            self.object = object
            self.provider = provider
            self.active = active
            self.emailAddress = emailAddress
            self.`protocol` = `protocol`
            self.firstName = firstName
            self.lastName = lastName
            self.providerUserId = providerUserId
            self.enterpriseConnectionId = enterpriseConnectionId
            self.publicMetadata = publicMetadata
            self.verification = verification
            self.enterpriseConnection = enterpriseConnection
            self.lastAuthenticatedAt = lastAuthenticatedAt
        }
    }
}

extension Clerk.EnterpriseAccount.Object {
    public var description: String { rawValue }
}

extension Clerk.EnterpriseAccount.ProtocolValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oauth": .oauth
            case "saml": .saml
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oauth: "oauth"
        case .saml: "saml"
        case .other(let value): value
        }
    }
}

extension Clerk.EnterpriseAccount.Verification {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["strategy"] == .string("ticket") { return .verificationTicket(try Clerk.VerificationTicket.coder.parse(json: json)) }
                if json.isObject && json["strategy"] == .string("saml") { return .verificationSaml(try Clerk.VerificationSaml.coder.parse(json: json)) }
                if json.isObject && Clerk.has(json, ["status", "strategy", "expire_at"]) { return .verificationOauth(try Clerk.VerificationOauth.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .verificationTicket(let value): try Clerk.VerificationTicket.coder.json(value)
                case .verificationSaml(let value): try Clerk.VerificationSaml.coder.json(value)
                case .verificationOauth(let value): try Clerk.VerificationOauth.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Clerk.EnterpriseAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enterpriseAccount = "enterprise_account"
    }
}

extension Clerk.EnterpriseAccount {
    public enum ProtocolValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth
        case saml
        case other(String)
    }
}

extension Clerk.EnterpriseAccount {
    public enum Verification: Hashable, Sendable, JSON.Coded {
        indirect case verificationTicket(Clerk.VerificationTicket)
        indirect case verificationSaml(Clerk.VerificationSaml)
        indirect case verificationOauth(Clerk.VerificationOauth)
        case other(JSON)
    }
}
