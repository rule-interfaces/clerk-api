public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.BetaFeatures {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domain: Domain.Interface, Sendable {
        public protocol Interface {
            func update(_ request: ClerkContracts1.BetaFeatures.Domain.Request.Update) async throws(Clerk.Failure)
        }
    }
}

extension ClerkContracts1.BetaFeatures.Domain: HTTP.Interface {}

extension ClerkContracts1.BetaFeatures.Domain.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/beta_features/domain"
        HTTP.Body.json(ClerkContracts1.BetaFeatures.Domain.Request.Update.self)
    }
}

extension ClerkContracts1.BetaFeatures.Domain {
    public enum Request {}
}

extension ClerkContracts1.BetaFeatures.Domain.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var homeUrl: String?
        public var isSecondary: Bool?

        public init(homeUrl: String? = nil, isSecondary: Bool? = nil) {
            self.homeUrl = homeUrl
            self.isSecondary = isSecondary
        }
    }
}
