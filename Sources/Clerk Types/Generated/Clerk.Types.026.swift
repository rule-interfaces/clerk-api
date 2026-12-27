public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domain: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.Domain.Object
        public var id: String
        public var name: String
        public var isSatellite: Bool
        public var frontendApiUrl: String
        public var developmentOrigin: String
        public var accountsPortalUrl: String?
        public var proxyUrl: String?
        public var cnameTargets: [Clerk.CNameTarget]?
        public var dnsTargets: [Clerk.DNSTarget]?

        public init(
            id: String,
            name: String,
            isSatellite: Bool,
            frontendApiUrl: String,
            developmentOrigin: String,
            accountsPortalUrl: String? = nil,
            proxyUrl: String? = nil,
            cnameTargets: [Clerk.CNameTarget]? = nil,
            dnsTargets: [Clerk.DNSTarget]? = nil
        ) {
            self.id = id
            self.name = name
            self.isSatellite = isSatellite
            self.frontendApiUrl = frontendApiUrl
            self.developmentOrigin = developmentOrigin
            self.accountsPortalUrl = accountsPortalUrl
            self.proxyUrl = proxyUrl
            self.cnameTargets = cnameTargets
            self.dnsTargets = dnsTargets
            self.object = .domain
        }

        private init(
            object: Clerk.Domain.Object,
            id: String,
            name: String,
            isSatellite: Bool,
            frontendApiUrl: String,
            developmentOrigin: String,
            accountsPortalUrl: String?,
            proxyUrl: String?,
            cnameTargets: [Clerk.CNameTarget]?,
            dnsTargets: [Clerk.DNSTarget]?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.isSatellite = isSatellite
            self.frontendApiUrl = frontendApiUrl
            self.developmentOrigin = developmentOrigin
            self.accountsPortalUrl = accountsPortalUrl
            self.proxyUrl = proxyUrl
            self.cnameTargets = cnameTargets
            self.dnsTargets = dnsTargets
        }
    }
}

extension Clerk.Domain.Object {
    public var description: String { rawValue }
}

extension Clerk.Domain {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case domain
    }
}
