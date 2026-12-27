public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CNameTarget: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var value: String
        public var required: Bool

        public init(host: String, value: String, required: Bool) {
            self.host = host
            self.value = value
            self.required = required
        }
    }
}
