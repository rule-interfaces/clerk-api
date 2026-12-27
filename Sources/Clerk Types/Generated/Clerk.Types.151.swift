public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLAccountConnection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var active: Bool
        public var provider: String
        public var syncUserAttributes: Bool
        public var createdAt: Int64
        public var updatedAt: Int64
        public var domain: String?
        public var domains: [String]?
        public var allowSubdomains: Bool?
        public var allowIdpInitiated: Bool?
        public var disableAdditionalIdentifications: Bool?

        public init(
            id: String,
            name: String,
            active: Bool,
            provider: String,
            syncUserAttributes: Bool,
            createdAt: Int64,
            updatedAt: Int64,
            domain: String? = nil,
            domains: [String]? = nil,
            allowSubdomains: Bool? = nil,
            allowIdpInitiated: Bool? = nil,
            disableAdditionalIdentifications: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.active = active
            self.provider = provider
            self.syncUserAttributes = syncUserAttributes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.domain = domain
            self.domains = domains
            self.allowSubdomains = allowSubdomains
            self.allowIdpInitiated = allowIdpInitiated
            self.disableAdditionalIdentifications = disableAdditionalIdentifications
        }
    }
}
