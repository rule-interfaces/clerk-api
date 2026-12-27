public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProxyCheck: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.ProxyCheck.Object
        public var id: String
        public var domainId: String
        public var proxyUrl: String
        public var successful: Bool
        public var createdAt: Int64
        public var updatedAt: Int64
        public var lastRunAt: Int64?

        public init(id: String, domainId: String, proxyUrl: String, successful: Bool, createdAt: Int64, updatedAt: Int64, lastRunAt: Int64? = nil) {
            self.id = id
            self.domainId = domainId
            self.proxyUrl = proxyUrl
            self.successful = successful
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastRunAt = lastRunAt
            self.object = .proxyCheck
        }

        private init(object: Clerk.ProxyCheck.Object, id: String, domainId: String, proxyUrl: String, successful: Bool, createdAt: Int64, updatedAt: Int64, lastRunAt: Int64?) {
            self.object = object
            self.id = id
            self.domainId = domainId
            self.proxyUrl = proxyUrl
            self.successful = successful
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastRunAt = lastRunAt
        }
    }
}

extension Clerk.ProxyCheck.Object {
    public var description: String { rawValue }
}

extension Clerk.ProxyCheck {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case proxyCheck = "proxy_check"
    }
}
