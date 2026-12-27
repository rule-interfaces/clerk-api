public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseAccountConnection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var `protocol`: String
        public var provider: String
        public var name: String
        public var active: Bool
        public var syncUserAttributes: Bool
        public var allowSubdomains: Bool
        public var allowIdpInitiated: Bool
        public var disableAdditionalIdentifications: Bool
        public var createdAt: Int64
        public var updatedAt: Int64
        public var logoPublicUrl: String?
        public var domain: String?
        public var domains: [String]?

        public init(
            id: String,
            protocol: String,
            provider: String,
            name: String,
            active: Bool,
            syncUserAttributes: Bool,
            allowSubdomains: Bool,
            allowIdpInitiated: Bool,
            disableAdditionalIdentifications: Bool,
            createdAt: Int64,
            updatedAt: Int64,
            logoPublicUrl: String? = nil,
            domain: String? = nil,
            domains: [String]? = nil
        ) {
            self.id = id
            self.`protocol` = `protocol`
            self.provider = provider
            self.name = name
            self.active = active
            self.syncUserAttributes = syncUserAttributes
            self.allowSubdomains = allowSubdomains
            self.allowIdpInitiated = allowIdpInitiated
            self.disableAdditionalIdentifications = disableAdditionalIdentifications
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.logoPublicUrl = logoPublicUrl
            self.domain = domain
            self.domains = domains
        }
    }
}
