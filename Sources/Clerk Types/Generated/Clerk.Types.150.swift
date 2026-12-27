public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationGoogleOneTap: Hashable, Sendable, JSON.Coded {
        public var status: Clerk.VerificationGoogleOneTap.Status
        public let strategy: Clerk.VerificationGoogleOneTap.Strategy
        public var object: String?
        public var expireAt: Int64?
        public var attempts: Int64?
        public var verifiedAtClient: String?
        public var error: Clerk.ClerkError?

        public init(
            status: Clerk.VerificationGoogleOneTap.Status,
            object: String? = nil,
            expireAt: Int64? = nil,
            attempts: Int64? = nil,
            verifiedAtClient: String? = nil,
            error: Clerk.ClerkError? = nil
        ) {
            self.status = status
            self.object = object
            self.expireAt = expireAt
            self.attempts = attempts
            self.verifiedAtClient = verifiedAtClient
            self.error = error
            self.strategy = .googleOneTap
        }

        private init(
            status: Clerk.VerificationGoogleOneTap.Status,
            strategy: Clerk.VerificationGoogleOneTap.Strategy,
            object: String?,
            expireAt: Int64?,
            attempts: Int64?,
            verifiedAtClient: String?,
            error: Clerk.ClerkError?
        ) {
            self.status = status
            self.strategy = strategy
            self.object = object
            self.expireAt = expireAt
            self.attempts = attempts
            self.verifiedAtClient = verifiedAtClient
            self.error = error
        }
    }
}

extension Clerk.VerificationGoogleOneTap.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension Clerk.VerificationGoogleOneTap.Strategy {
    public var description: String { rawValue }
}

extension Clerk.VerificationGoogleOneTap {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}

extension Clerk.VerificationGoogleOneTap {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleOneTap = "google_one_tap"
    }
}
