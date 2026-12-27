public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VerificationTicket: Hashable, Sendable, JSON.Coded {
        public var status: Clerk.VerificationTicket.Status
        public let strategy: Clerk.VerificationTicket.Strategy
        public var object: String?
        public var attempts: Int64?
        public var expireAt: Int64?
        public var verifiedAtClient: String?

        public init(status: Clerk.VerificationTicket.Status, object: String? = nil, attempts: Int64? = nil, expireAt: Int64? = nil, verifiedAtClient: String? = nil) {
            self.status = status
            self.object = object
            self.attempts = attempts
            self.expireAt = expireAt
            self.verifiedAtClient = verifiedAtClient
            self.strategy = .ticket
        }

        private init(status: Clerk.VerificationTicket.Status, strategy: Clerk.VerificationTicket.Strategy, object: String?, attempts: Int64?, expireAt: Int64?, verifiedAtClient: String?) {
            self.status = status
            self.strategy = strategy
            self.object = object
            self.attempts = attempts
            self.expireAt = expireAt
            self.verifiedAtClient = verifiedAtClient
        }
    }
}

extension Clerk.VerificationTicket.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .verified: "verified"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension Clerk.VerificationTicket.Strategy {
    public var description: String { rawValue }
}

extension Clerk.VerificationTicket {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case expired
        case other(String)
    }
}

extension Clerk.VerificationTicket {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ticket
    }
}
