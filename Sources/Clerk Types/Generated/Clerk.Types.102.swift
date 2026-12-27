public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationAdmin: Hashable, Sendable, JSON.Coded {
        public let status: Clerk.VerificationAdmin.Status
        public let strategy: Clerk.VerificationAdmin.Strategy
        public var object: String?
        public var attempts: Int64?
        public var expireAt: Int64?
        public var verifiedAtClient: String?

        public init(object: String? = nil, attempts: Int64? = nil, expireAt: Int64? = nil, verifiedAtClient: String? = nil) {
            self.object = object
            self.attempts = attempts
            self.expireAt = expireAt
            self.verifiedAtClient = verifiedAtClient
            self.status = .verified
            self.strategy = .admin
        }

        private init(status: Clerk.VerificationAdmin.Status, strategy: Clerk.VerificationAdmin.Strategy, object: String?, attempts: Int64?, expireAt: Int64?, verifiedAtClient: String?) {
            self.status = status
            self.strategy = strategy
            self.object = object
            self.attempts = attempts
            self.expireAt = expireAt
            self.verifiedAtClient = verifiedAtClient
        }
    }
}

extension Clerk.VerificationAdmin.Status {
    public var description: String { rawValue }
}

extension Clerk.VerificationAdmin.Strategy {
    public var description: String { rawValue }
}

extension Clerk.VerificationAdmin {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case verified
    }
}

extension Clerk.VerificationAdmin {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case admin
    }
}
