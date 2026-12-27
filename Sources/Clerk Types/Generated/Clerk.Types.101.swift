public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationOtp: Hashable, Sendable, JSON.Coded {
        public var status: Clerk.VerificationOtp.Status
        public var strategy: Clerk.VerificationOtp.Strategy
        public var object: String?
        public var attempts: Int64?
        public var expireAt: Int64?
        public var channel: String?
        public var verifiedAtClient: String?

        public init(
            status: Clerk.VerificationOtp.Status,
            strategy: Clerk.VerificationOtp.Strategy,
            object: String? = nil,
            attempts: Int64? = nil,
            expireAt: Int64? = nil,
            channel: String? = nil,
            verifiedAtClient: String? = nil
        ) {
            self.status = status
            self.strategy = strategy
            self.object = object
            self.attempts = attempts
            self.expireAt = expireAt
            self.channel = channel
            self.verifiedAtClient = verifiedAtClient
        }
    }
}

extension Clerk.VerificationOtp.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            case "failed": .failed
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .verified: "verified"
        case .failed: "failed"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Clerk.VerificationOtp.Strategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "phone_code": .phoneCode
            case "email_code": .emailCode
            case "reset_password_email_code": .resetPasswordEmailCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phoneCode: "phone_code"
        case .emailCode: "email_code"
        case .resetPasswordEmailCode: "reset_password_email_code"
        case .other(let value): value
        }
    }
}

extension Clerk.VerificationOtp {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case failed
        case expired
        case other(String)
    }
}

extension Clerk.VerificationOtp {
    public enum Strategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phoneCode
        case emailCode
        case resetPasswordEmailCode
        case other(String)
    }
}
