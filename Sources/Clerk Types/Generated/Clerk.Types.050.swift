public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedirectURL: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.RedirectURL.Object
        public var id: String
        public var url: String
        public var createdAt: Int64
        public var updatedAt: Int64

        public init(id: String, url: String, createdAt: Int64, updatedAt: Int64) {
            self.id = id
            self.url = url
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .redirectUrl
        }

        private init(object: Clerk.RedirectURL.Object, id: String, url: String, createdAt: Int64, updatedAt: Int64) {
            self.object = object
            self.id = id
            self.url = url
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Clerk.RedirectURL.Object {
    public var description: String { rawValue }
}

extension Clerk.RedirectURL {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case redirectUrl = "redirect_url"
    }
}
