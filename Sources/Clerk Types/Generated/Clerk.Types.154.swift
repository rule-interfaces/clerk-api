public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignUpVerification: Hashable, Sendable, JSON.Coded {
        public var nextAction: Clerk.SignUpVerification.NextAction?
        public var supportedStrategies: [String]?
        @Rest
        public var additional: [String: JSON]

        public init(nextAction: Clerk.SignUpVerification.NextAction? = nil, supportedStrategies: [String]? = nil, additional: [String: JSON] = [:]) {
            self.nextAction = nextAction
            self.supportedStrategies = supportedStrategies
            self.additional = additional
        }
    }
}

extension Clerk.SignUpVerification.NextAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "needs_prepare": .needsPrepare
            case "needs_attempt": .needsAttempt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .needsPrepare: "needs_prepare"
        case .needsAttempt: "needs_attempt"
        case .other(let value): value
        }
    }
}

extension Clerk.SignUpVerification {
    public enum NextAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case needsPrepare
        case needsAttempt
        case other(String)
    }
}
