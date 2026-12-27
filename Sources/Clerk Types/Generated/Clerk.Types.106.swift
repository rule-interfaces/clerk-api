public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationEmailLink: Hashable, Sendable, JSON.Coded {
        public var status: Clerk.VerificationEmailLink.Status
        public let strategy: Clerk.VerificationEmailLink.Strategy
        public var object: String?
        public var attempts: Int64?
        public var expireAt: Int64?
        public var verifiedAtClient: String?

        public init(status: Clerk.VerificationEmailLink.Status, object: String? = nil, attempts: Int64? = nil, expireAt: Int64? = nil, verifiedAtClient: String? = nil) {
            self.status = status
            self.object = object
            self.attempts = attempts
            self.expireAt = expireAt
            self.verifiedAtClient = verifiedAtClient
            self.strategy = .emailLink
        }

        private init(status: Clerk.VerificationEmailLink.Status, strategy: Clerk.VerificationEmailLink.Strategy, object: String?, attempts: Int64?, expireAt: Int64?, verifiedAtClient: String?) {
            self.status = status
            self.strategy = strategy
            self.object = object
            self.attempts = attempts
            self.expireAt = expireAt
            self.verifiedAtClient = verifiedAtClient
        }
    }
}

extension Clerk.VerificationEmailLink.Status {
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

extension Clerk.VerificationEmailLink.Strategy {
    public var description: String { rawValue }
}

extension Clerk.VerificationEmailLink {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case failed
        case expired
        case other(String)
    }
}

extension Clerk.VerificationEmailLink {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailLink = "email_link"
    }
}
