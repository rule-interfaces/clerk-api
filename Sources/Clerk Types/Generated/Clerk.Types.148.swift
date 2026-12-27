public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationPasskey: Hashable, Sendable, JSON.Coded {
        public let status: Clerk.VerificationPasskey.Status
        public let strategy: Clerk.VerificationPasskey.Strategy
        public var object: String?
        public var nonce: String?
        public var message: String?
        public var attempts: Int64?
        public var expireAt: Int64?
        public var verifiedAtClient: String?

        public init(object: String? = nil, nonce: String? = nil, message: String? = nil, attempts: Int64? = nil, expireAt: Int64? = nil, verifiedAtClient: String? = nil) {
            self.object = object
            self.nonce = nonce
            self.message = message
            self.attempts = attempts
            self.expireAt = expireAt
            self.verifiedAtClient = verifiedAtClient
            self.status = .verified
            self.strategy = .passkey
        }

        private init(
            status: Clerk.VerificationPasskey.Status,
            strategy: Clerk.VerificationPasskey.Strategy,
            object: String?,
            nonce: String?,
            message: String?,
            attempts: Int64?,
            expireAt: Int64?,
            verifiedAtClient: String?
        ) {
            self.status = status
            self.strategy = strategy
            self.object = object
            self.nonce = nonce
            self.message = message
            self.attempts = attempts
            self.expireAt = expireAt
            self.verifiedAtClient = verifiedAtClient
        }
    }
}

extension Clerk.VerificationPasskey.Status {
    public var description: String { rawValue }
}

extension Clerk.VerificationPasskey.Strategy {
    public var description: String { rawValue }
}

extension Clerk.VerificationPasskey {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case verified
    }
}

extension Clerk.VerificationPasskey {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkey
    }
}
