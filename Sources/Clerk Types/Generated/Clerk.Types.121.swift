public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cookies: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.Cookies.Object
        public var cookies: [String]

        public init(cookies: [String]) {
            self.cookies = cookies
            self.object = .cookies
        }

        private init(object: Clerk.Cookies.Object, cookies: [String]) {
            self.object = object
            self.cookies = cookies
        }
    }
}

extension Clerk.Cookies.Object {
    public var description: String { rawValue }
}

extension Clerk.Cookies {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cookies
    }
}
