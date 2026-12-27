public import Clerk_Types
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface

extension ClerkContracts1.Public {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Interstitial: Interstitial.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ClerkContracts1.Public.Interstitial.Request.GetQuery) async throws(Clerk.Failure)
        }
    }
}

extension ClerkContracts1.Public.Interstitial: HTTP.Interface {}

extension ClerkContracts1.Public.Interstitial.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/public/interstitial"
        HTTP.Query.form(ClerkContracts1.Public.Interstitial.Request.GetQuery.self)
    }
}

extension ClerkContracts1.Public.Interstitial {
    public enum Request {}
}

extension ClerkContracts1.Public.Interstitial.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("frontendApi")
        public var frontendApi: String?
        @Named("frontend_api")
        public var frontendApi2: String?
        public var publishableKey: String?
        public var proxyUrl: String?
        public var domain: String?
        public var signInUrl: String?
        public var useDomainForScript: Bool?

        public init(
            frontendApi: String? = nil,
            frontendApi2: String? = nil,
            publishableKey: String? = nil,
            proxyUrl: String? = nil,
            domain: String? = nil,
            signInUrl: String? = nil,
            useDomainForScript: Bool? = nil
        ) {
            self.frontendApi = frontendApi
            self.frontendApi2 = frontendApi2
            self.publishableKey = publishableKey
            self.proxyUrl = proxyUrl
            self.domain = domain
            self.signInUrl = signInUrl
            self.useDomainForScript = useDomainForScript
        }
    }
}
