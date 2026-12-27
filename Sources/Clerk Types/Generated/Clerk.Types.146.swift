public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClerkError: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var longMessage: String
        public var code: String
        public var meta: JSON?

        public init(message: String, longMessage: String, code: String, meta: JSON? = nil) {
            self.message = message
            self.longMessage = longMessage
            self.code = code
            self.meta = meta
        }
    }
}
