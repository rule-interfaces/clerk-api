public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationFromOauth: Hashable, Sendable, JSON.Coded {
        public var status: Clerk.VerificationFromOauth.Status
        public var strategy: String
        public var object: String?
        public var error: Clerk.ClerkError?
        public var expireAt: Int64?
        public var attempts: Int64?
        public var verifiedAtClient: String?

        public init(
            status: Clerk.VerificationFromOauth.Status,
            strategy: String,
            object: String? = nil,
            error: Clerk.ClerkError? = nil,
            expireAt: Int64? = nil,
            attempts: Int64? = nil,
            verifiedAtClient: String? = nil
        ) {
            self.status = status
            self.strategy = strategy
            self.object = object
            self.error = error
            self.expireAt = expireAt
            self.attempts = attempts
            self.verifiedAtClient = verifiedAtClient
        }
    }
}

extension Clerk.VerificationFromOauth.Status {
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

extension Clerk.VerificationFromOauth {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case other(String)
    }
}
