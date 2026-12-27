public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProxyChecks: ProxyChecks.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ClerkContracts2.ProxyChecks.Request.Create) async throws(Clerk.Failure) -> Clerk.ProxyCheck
        }
    }
}

extension ClerkContracts2.ProxyChecks: HTTP.Interface {}

extension ClerkContracts2.ProxyChecks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/proxy_checks"
        HTTP.Body.json(ClerkContracts2.ProxyChecks.Request.Create.self)
    }
}

extension ClerkContracts2.ProxyChecks {
    public enum Request {}
}

extension ClerkContracts2.ProxyChecks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domainId: String?
        public var proxyUrl: String?

        public init(domainId: String? = nil, proxyUrl: String? = nil) {
            self.domainId = domainId
            self.proxyUrl = proxyUrl
        }
    }
}
