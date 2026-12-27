public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionTask: Hashable, Sendable, JSON.Coded {
        public var key: String

        public init(key: String) {
            self.key = key
        }
    }
}
