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
    public struct Instance: Instance.Interface, Sendable {
        public protocol Interface {
            var restrictions: ClerkContracts1.Instance.Restrictions { get }
            var protect: ClerkContracts1.Instance.Protect { get }
            var communication: ClerkContracts1.Instance.Communication { get }
            var oauthApplicationSettings: ClerkContracts1.Instance.OauthApplicationSettings { get }
            var changeDomain: ClerkContracts1.Instance.ChangeDomain { get }
            var organizationSettings: ClerkContracts1.Instance.OrganizationSettings { get }
            func get() async throws(Clerk.Failure) -> Clerk.Instance
            func update(_ request: ClerkContracts1.Instance.Request.Update) async throws(Clerk.Failure)
        }
    }
}

extension ClerkContracts1.Instance: HTTP.Interface {}

extension ClerkContracts1.Instance.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/instance"
    }
}

extension ClerkContracts1.Instance.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/instance"
        HTTP.Body.json(ClerkContracts1.Instance.Request.Update.self)
    }
}

extension ClerkContracts1.Instance {
    public enum Request {}
}

extension ClerkContracts1.Instance.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var testMode: Bool?
        public var hibp: Bool?
        public var supportEmail: String?
        public var clerkJsVersion: String?
        public var developmentOrigin: String?
        public var allowedOrigins: [String]?
        public var allowedSubdomains: [String]?
        public var subdomainAllowlistEnabled: Bool?
        public var cookielessDev: Bool?
        public var urlBasedSessionSyncing: Bool?
        public var preferredSignInStrategyWhenPasswordRequired: ClerkContracts1.Instance.Request.Update.PreferredSignInStrategyWhenPasswordRequired?

        public init(
            testMode: Bool? = nil,
            hibp: Bool? = nil,
            supportEmail: String? = nil,
            clerkJsVersion: String? = nil,
            developmentOrigin: String? = nil,
            allowedOrigins: [String]? = nil,
            allowedSubdomains: [String]? = nil,
            subdomainAllowlistEnabled: Bool? = nil,
            cookielessDev: Bool? = nil,
            urlBasedSessionSyncing: Bool? = nil,
            preferredSignInStrategyWhenPasswordRequired: ClerkContracts1.Instance.Request.Update.PreferredSignInStrategyWhenPasswordRequired? = nil
        ) {
            self.testMode = testMode
            self.hibp = hibp
            self.supportEmail = supportEmail
            self.clerkJsVersion = clerkJsVersion
            self.developmentOrigin = developmentOrigin
            self.allowedOrigins = allowedOrigins
            self.allowedSubdomains = allowedSubdomains
            self.subdomainAllowlistEnabled = subdomainAllowlistEnabled
            self.cookielessDev = cookielessDev
            self.urlBasedSessionSyncing = urlBasedSessionSyncing
            self.preferredSignInStrategyWhenPasswordRequired = preferredSignInStrategyWhenPasswordRequired
        }
    }
}

extension ClerkContracts1.Instance.Request.Update.PreferredSignInStrategyWhenPasswordRequired {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "password": .password
            case "otp": .otp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .password: "password"
        case .otp: "otp"
        case .other(let value): value
        }
    }
}

extension ClerkContracts1.Instance.Request.Update {
    public enum PreferredSignInStrategyWhenPasswordRequired: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case password
        case otp
        case other(String)
    }
}
