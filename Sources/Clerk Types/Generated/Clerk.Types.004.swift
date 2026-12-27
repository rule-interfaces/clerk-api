public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailAddress: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.EmailAddress.Object
        public var emailAddress: String
        public var reserved: Bool
        public var linkedTo: [Clerk.IdentificationLink]
        public var createdAt: Int64
        public var updatedAt: Int64
        public var id: String?
        public var verification: Clerk.EmailAddress.Verification?
        public var matchesSsoConnection: Bool?

        public init(
            emailAddress: String,
            reserved: Bool,
            linkedTo: [Clerk.IdentificationLink],
            createdAt: Int64,
            updatedAt: Int64,
            id: String? = nil,
            verification: Clerk.EmailAddress.Verification? = nil,
            matchesSsoConnection: Bool? = nil
        ) {
            self.emailAddress = emailAddress
            self.reserved = reserved
            self.linkedTo = linkedTo
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.id = id
            self.verification = verification
            self.matchesSsoConnection = matchesSsoConnection
            self.object = .emailAddress
        }

        private init(
            object: Clerk.EmailAddress.Object,
            emailAddress: String,
            reserved: Bool,
            linkedTo: [Clerk.IdentificationLink],
            createdAt: Int64,
            updatedAt: Int64,
            id: String?,
            verification: Clerk.EmailAddress.Verification?,
            matchesSsoConnection: Bool?
        ) {
            self.object = object
            self.emailAddress = emailAddress
            self.reserved = reserved
            self.linkedTo = linkedTo
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.id = id
            self.verification = verification
            self.matchesSsoConnection = matchesSsoConnection
        }
    }
}

extension Clerk.EmailAddress.Object {
    public var description: String { rawValue }
}

extension Clerk.EmailAddress.Verification {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("verification_admin") && json["status"] == .string("verified") && json["strategy"] == .string("admin") {
                    return .verificationAdmin(try Clerk.VerificationAdmin.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("verification_scim") && json["status"] == .string("verified") && json["strategy"] == .string("scim") {
                    return .verificationScim(try Clerk.VerificationScim.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("verification_ticket") && json["strategy"] == .string("ticket") {
                    return .verificationTicket(try Clerk.VerificationTicket.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("verification_saml") && json["strategy"] == .string("saml") {
                    return .verificationSaml(try Clerk.VerificationSaml.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("verification_email_link") && json["strategy"] == .string("email_link") {
                    return .verificationEmailLink(try Clerk.VerificationEmailLink.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("verification_otp") { return .verificationOtp(try Clerk.VerificationOtp.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("verification_from_oauth") { return .verificationFromOauth(try Clerk.VerificationFromOauth.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .verificationOtp(let value): try Clerk.VerificationOtp.coder.json(value)
                case .verificationAdmin(let value): try Clerk.VerificationAdmin.coder.json(value)
                case .verificationFromOauth(let value): try Clerk.VerificationFromOauth.coder.json(value)
                case .verificationTicket(let value): try Clerk.VerificationTicket.coder.json(value)
                case .verificationSaml(let value): try Clerk.VerificationSaml.coder.json(value)
                case .verificationEmailLink(let value): try Clerk.VerificationEmailLink.coder.json(value)
                case .verificationScim(let value): try Clerk.VerificationScim.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Clerk.EmailAddress {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailAddress = "email_address"
    }
}

extension Clerk.EmailAddress {
    public enum Verification: Hashable, Sendable, JSON.Coded {
        indirect case verificationOtp(Clerk.VerificationOtp)
        indirect case verificationAdmin(Clerk.VerificationAdmin)
        indirect case verificationFromOauth(Clerk.VerificationFromOauth)
        indirect case verificationTicket(Clerk.VerificationTicket)
        indirect case verificationSaml(Clerk.VerificationSaml)
        indirect case verificationEmailLink(Clerk.VerificationEmailLink)
        indirect case verificationScim(Clerk.VerificationScim)
        case other(JSON)
    }
}
