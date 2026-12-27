public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationScim: Hashable, Sendable, JSON.Coded {
        public let status: Clerk.VerificationScim.Status
        public let strategy: Clerk.VerificationScim.Strategy
        public var object: String?
        public var attempts: Int64?
        public var expireAt: Int64?

        public init(object: String? = nil, attempts: Int64? = nil, expireAt: Int64? = nil) {
            self.object = object
            self.attempts = attempts
            self.expireAt = expireAt
            self.status = .verified
            self.strategy = .scim
        }

        private init(status: Clerk.VerificationScim.Status, strategy: Clerk.VerificationScim.Strategy, object: String?, attempts: Int64?, expireAt: Int64?) {
            self.status = status
            self.strategy = strategy
            self.object = object
            self.attempts = attempts
            self.expireAt = expireAt
        }
    }
}

extension Clerk.VerificationScim.Status {
    public var description: String { rawValue }
}

extension Clerk.VerificationScim.Strategy {
    public var description: String { rawValue }
}

extension Clerk.VerificationScim {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case verified
    }
}

extension Clerk.VerificationScim {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scim
    }
}
