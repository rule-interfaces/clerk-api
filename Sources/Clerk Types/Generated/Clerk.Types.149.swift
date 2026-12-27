public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationOauth: Hashable, Sendable, JSON.Coded {
        public var status: Clerk.VerificationOauth.Status
        public var strategy: String
        public var expireAt: Int64
        public var object: String?
        public var externalVerificationRedirectUrl: String?
        public var error: Clerk.ClerkError?
        public var attempts: Int64?
        public var verifiedAtClient: String?

        public init(
            status: Clerk.VerificationOauth.Status,
            strategy: String,
            expireAt: Int64,
            object: String? = nil,
            externalVerificationRedirectUrl: String? = nil,
            error: Clerk.ClerkError? = nil,
            attempts: Int64? = nil,
            verifiedAtClient: String? = nil
        ) {
            self.status = status
            self.strategy = strategy
            self.expireAt = expireAt
            self.object = object
            self.externalVerificationRedirectUrl = externalVerificationRedirectUrl
            self.error = error
            self.attempts = attempts
            self.verifiedAtClient = verifiedAtClient
        }
    }
}

extension Clerk.VerificationOauth.Status {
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

extension Clerk.VerificationOauth {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case failed
        case expired
        case transferable
        case other(String)
    }
}
