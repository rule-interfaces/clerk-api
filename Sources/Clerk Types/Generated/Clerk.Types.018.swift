public import JSON

extension Clerk {
    public enum SessionRefresh: Hashable, Sendable, JSON.Coded {
        indirect case token(Clerk.Token)
        indirect case cookies(Clerk.Cookies)
        case other(JSON)
    }
}

extension Clerk.SessionRefresh {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("token") { return .token(try Clerk.Token.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("cookies") { return .cookies(try Clerk.Cookies.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .token(let value): try Clerk.Token.coder.json(value)
                case .cookies(let value): try Clerk.Cookies.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
