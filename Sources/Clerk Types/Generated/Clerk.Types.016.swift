public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reverification: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.Reverification.Object
        public var id: String
        public var sessionId: String
        public var userId: String
        public var level: Clerk.Reverification.Level
        public var status: Clerk.Reverification.Status
        public var createdAt: Int64
        public var updatedAt: Int64
        public var firstFactorVerifiedAt: Int64?
        public var secondFactorVerifiedAt: Int64?

        public init(
            id: String,
            sessionId: String,
            userId: String,
            level: Clerk.Reverification.Level,
            status: Clerk.Reverification.Status,
            createdAt: Int64,
            updatedAt: Int64,
            firstFactorVerifiedAt: Int64? = nil,
            secondFactorVerifiedAt: Int64? = nil
        ) {
            self.id = id
            self.sessionId = sessionId
            self.userId = userId
            self.level = level
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.firstFactorVerifiedAt = firstFactorVerifiedAt
            self.secondFactorVerifiedAt = secondFactorVerifiedAt
            self.object = .reverification
        }

        private init(
            object: Clerk.Reverification.Object,
            id: String,
            sessionId: String,
            userId: String,
            level: Clerk.Reverification.Level,
            status: Clerk.Reverification.Status,
            createdAt: Int64,
            updatedAt: Int64,
            firstFactorVerifiedAt: Int64?,
            secondFactorVerifiedAt: Int64?
        ) {
            self.object = object
            self.id = id
            self.sessionId = sessionId
            self.userId = userId
            self.level = level
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.firstFactorVerifiedAt = firstFactorVerifiedAt
            self.secondFactorVerifiedAt = secondFactorVerifiedAt
        }
    }
}

extension Clerk.Reverification.Object {
    public var description: String { rawValue }
}

extension Clerk.Reverification.Level {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "first_factor": .firstFactor
            case "second_factor": .secondFactor
            case "multi_factor": .multiFactor
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .firstFactor: "first_factor"
        case .secondFactor: "second_factor"
        case .multiFactor: "multi_factor"
        case .other(let value): value
        }
    }
}

extension Clerk.Reverification.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "needs_first_factor": .needsFirstFactor
            case "needs_second_factor": .needsSecondFactor
            case "complete": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .needsFirstFactor: "needs_first_factor"
        case .needsSecondFactor: "needs_second_factor"
        case .complete: "complete"
        case .other(let value): value
        }
    }
}

extension Clerk.Reverification {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reverification
    }
}

extension Clerk.Reverification {
    public enum Level: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case firstFactor
        case secondFactor
        case multiFactor
        case other(String)
    }
}

extension Clerk.Reverification {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case needsFirstFactor
        case needsSecondFactor
        case complete
        case other(String)
    }
}
