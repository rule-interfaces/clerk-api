public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.Token.Object
        public var jwt: String

        public init(jwt: String) {
            self.jwt = jwt
            self.object = .token
        }

        private init(object: Clerk.Token.Object, jwt: String) {
            self.object = object
            self.jwt = jwt
        }
    }
}

extension Clerk.Token.Object {
    public var description: String { rawValue }
}

extension Clerk.Token {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case token
    }
}
