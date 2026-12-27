import Coder_Macros
public import JSON
public import JSON_Macros

extension Clerk.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var errors: [Entry]?

        public init(errors: [Entry]? = nil) {
            self.errors = errors
        }
    }
}

extension Clerk.Failure.Explanation {
    public var code: String? { errors?.first?.code }

    public var reason: String? { errors?.first?.longMessage ?? errors?.first?.message }
}
