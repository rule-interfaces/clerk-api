import Coder_Macros
public import JSON
public import JSON_Macros

extension Clerk.Failure.Explanation {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Entry: JSON.Coded, Hashable, Sendable {
        public var code: String?
        public var message: String?
        public var longMessage: String?

        public init(code: String? = nil, message: String? = nil, longMessage: String? = nil) {
            self.code = code
            self.message = message
            self.longMessage = longMessage
        }
    }
}
