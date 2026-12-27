public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Clerk.Failure) -> Clerk.Domains
            func create(_ request: ClerkContracts1.Domains.Request.Create) async throws(Clerk.Failure) -> Clerk.Domain
            func update(domainId: String, _ request: ClerkContracts1.Domains.Request.Update) async throws(Clerk.Failure) -> Clerk.Domain
            func delete(domainId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts1.Domains: HTTP.Interface {}

extension ClerkContracts1.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/domains"
    }
}

extension ClerkContracts1.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/domains"
        HTTP.Body.json(ClerkContracts1.Domains.Request.Create.self)
    }
}

extension ClerkContracts1.Domains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/domains"
        \.domainId
        HTTP.Body.json(ClerkContracts1.Domains.Request.Update.self)
    }
}

extension ClerkContracts1.Domains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/domains"
        \.domainId
    }
}

extension ClerkContracts1.Domains {
    public enum Request {}
}

extension ClerkContracts1.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var isSatellite: Bool
        public var proxyUrl: String?

        public init(name: String, isSatellite: Bool, proxyUrl: String? = nil) {
            self.name = name
            self.isSatellite = isSatellite
            self.proxyUrl = proxyUrl
        }
    }
}

extension ClerkContracts1.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var proxyUrl: String?
        public var isSecondary: Bool?

        public init(name: String? = nil, proxyUrl: String? = nil, isSecondary: Bool? = nil) {
            self.name = name
            self.proxyUrl = proxyUrl
            self.isSecondary = isSecondary
        }
    }
}
