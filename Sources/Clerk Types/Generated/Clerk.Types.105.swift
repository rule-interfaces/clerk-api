public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationSaml: Hashable, Sendable, JSON.Coded {
        public var status: Clerk.VerificationSaml.Status
        public let strategy: Clerk.VerificationSaml.Strategy
        public var object: String?
        public var externalVerificationRedirectUrl: String?
        public var error: Clerk.ClerkError?
        public var expireAt: Int64?
        public var attempts: Int64?
        public var verifiedAtClient: String?

        public init(
            status: Clerk.VerificationSaml.Status,
            object: String? = nil,
            externalVerificationRedirectUrl: String? = nil,
            error: Clerk.ClerkError? = nil,
            expireAt: Int64? = nil,
            attempts: Int64? = nil,
            verifiedAtClient: String? = nil
        ) {
            self.status = status
            self.object = object
            self.externalVerificationRedirectUrl = externalVerificationRedirectUrl
            self.error = error
            self.expireAt = expireAt
            self.attempts = attempts
            self.verifiedAtClient = verifiedAtClient
            self.strategy = .saml
        }

        private init(
            status: Clerk.VerificationSaml.Status,
            strategy: Clerk.VerificationSaml.Strategy,
            object: String?,
            externalVerificationRedirectUrl: String?,
            error: Clerk.ClerkError?,
            expireAt: Int64?,
            attempts: Int64?,
            verifiedAtClient: String?
        ) {
            self.status = status
            self.strategy = strategy
            self.object = object
            self.externalVerificationRedirectUrl = externalVerificationRedirectUrl
            self.error = error
            self.expireAt = expireAt
            self.attempts = attempts
            self.verifiedAtClient = verifiedAtClient
        }
    }
}

extension Clerk.VerificationSaml.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            case "failed": .failed
            case "expired": .expired
            case "transferable": .transferable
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
        case .transferable: "transferable"
        case .other(let value): value
        }
    }
}

extension Clerk.VerificationSaml.Strategy {
    public var description: String { rawValue }
}

extension Clerk.VerificationSaml {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case failed
        case expired
        case transferable
        case other(String)
    }
}

extension Clerk.VerificationSaml {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case saml
    }
}
