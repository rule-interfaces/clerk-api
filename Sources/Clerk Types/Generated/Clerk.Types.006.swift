public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PhoneNumber: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.PhoneNumber.Object
        public var phoneNumber: String
        public var reserved: Bool
        public var linkedTo: [Clerk.IdentificationLink]
        public var createdAt: Int64
        public var updatedAt: Int64
        public var id: String?
        public var reservedForSecondFactor: Bool?
        public var defaultSecondFactor: Bool?
        public var verification: Clerk.PhoneNumber.Verification?
        public var backupCodes: [String]?

        public init(
            phoneNumber: String,
            reserved: Bool,
            linkedTo: [Clerk.IdentificationLink],
            createdAt: Int64,
            updatedAt: Int64,
            id: String? = nil,
            reservedForSecondFactor: Bool? = nil,
            defaultSecondFactor: Bool? = nil,
            verification: Clerk.PhoneNumber.Verification? = nil,
            backupCodes: [String]? = nil
        ) {
            self.phoneNumber = phoneNumber
            self.reserved = reserved
            self.linkedTo = linkedTo
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.id = id
            self.reservedForSecondFactor = reservedForSecondFactor
            self.defaultSecondFactor = defaultSecondFactor
            self.verification = verification
            self.backupCodes = backupCodes
            self.object = .phoneNumber
        }

        private init(
            object: Clerk.PhoneNumber.Object,
            phoneNumber: String,
            reserved: Bool,
            linkedTo: [Clerk.IdentificationLink],
            createdAt: Int64,
            updatedAt: Int64,
            id: String?,
            reservedForSecondFactor: Bool?,
            defaultSecondFactor: Bool?,
            verification: Clerk.PhoneNumber.Verification?,
            backupCodes: [String]?
        ) {
            self.object = object
            self.phoneNumber = phoneNumber
            self.reserved = reserved
            self.linkedTo = linkedTo
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.id = id
            self.reservedForSecondFactor = reservedForSecondFactor
            self.defaultSecondFactor = defaultSecondFactor
            self.verification = verification
            self.backupCodes = backupCodes
        }
    }
}

extension Clerk.PhoneNumber.Object {
    public var description: String { rawValue }
}

extension Clerk.PhoneNumber.Verification {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("verification_admin") && json["status"] == .string("verified") && json["strategy"] == .string("admin") {
                    return .verificationAdmin(try Clerk.VerificationAdmin.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("verification_otp") { return .verificationOtp(try Clerk.VerificationOtp.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .verificationOtp(let value): try Clerk.VerificationOtp.coder.json(value)
                case .verificationAdmin(let value): try Clerk.VerificationAdmin.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Clerk.PhoneNumber {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case phoneNumber = "phone_number"
    }
}

extension Clerk.PhoneNumber {
    public enum Verification: Hashable, Sendable, JSON.Coded {
        indirect case verificationOtp(Clerk.VerificationOtp)
        indirect case verificationAdmin(Clerk.VerificationAdmin)
        case other(JSON)
    }
}
