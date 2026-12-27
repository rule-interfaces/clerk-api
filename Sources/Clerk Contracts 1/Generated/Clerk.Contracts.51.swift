public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Instance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ChangeDomain: ChangeDomain.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ClerkContracts1.Instance.ChangeDomain.Request.Create) async throws(Clerk.Failure)
        }
    }
}

extension ClerkContracts1.Instance.ChangeDomain: HTTP.Interface {}

extension ClerkContracts1.Instance.ChangeDomain.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/instance/change_domain"
        HTTP.Body.json(ClerkContracts1.Instance.ChangeDomain.Request.Create.self)
    }
}

extension ClerkContracts1.Instance.ChangeDomain {
    public enum Request {}
}

extension ClerkContracts1.Instance.ChangeDomain.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var homeUrl: String?
        public var isSecondary: Bool?

        public init(homeUrl: String? = nil, isSecondary: Bool? = nil) {
            self.homeUrl = homeUrl
            self.isSecondary = isSecondary
        }
    }
}
