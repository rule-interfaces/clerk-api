public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestingToken: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.TestingToken.Object
        public var token: String
        public var expiresAt: Int64

        public init(token: String, expiresAt: Int64) {
            self.token = token
            self.expiresAt = expiresAt
            self.object = .testingToken
        }

        private init(object: Clerk.TestingToken.Object, token: String, expiresAt: Int64) {
            self.object = object
            self.token = token
            self.expiresAt = expiresAt
        }
    }
}

extension Clerk.TestingToken.Object {
    public var description: String { rawValue }
}

extension Clerk.TestingToken {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case testingToken = "testing_token"
    }
}
