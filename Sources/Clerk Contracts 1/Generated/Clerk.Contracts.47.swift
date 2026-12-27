public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Instance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Restrictions: Restrictions.Interface, Sendable {
        public protocol Interface {
            func update(_ request: ClerkContracts1.Instance.Restrictions.Request.Update) async throws(Clerk.Failure) -> Clerk.InstanceRestrictions
        }
    }
}

extension ClerkContracts1.Instance.Restrictions: HTTP.Interface {}

extension ClerkContracts1.Instance.Restrictions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/instance/restrictions"
        HTTP.Body.json(ClerkContracts1.Instance.Restrictions.Request.Update.self)
    }
}

extension ClerkContracts1.Instance.Restrictions {
    public enum Request {}
}

extension ClerkContracts1.Instance.Restrictions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowlist: Bool?
        public var blocklist: Bool?
        public var allowlistBlocklistDisabledOnSignIn: Bool?
        public var blockEmailSubaddresses: Bool?
        public var blockDisposableEmailDomains: Bool?

        public init(allowlist: Bool? = nil, blocklist: Bool? = nil, allowlistBlocklistDisabledOnSignIn: Bool? = nil, blockEmailSubaddresses: Bool? = nil, blockDisposableEmailDomains: Bool? = nil) {
            self.allowlist = allowlist
            self.blocklist = blocklist
            self.allowlistBlocklistDisabledOnSignIn = allowlistBlocklistDisabledOnSignIn
            self.blockEmailSubaddresses = blockEmailSubaddresses
            self.blockDisposableEmailDomains = blockDisposableEmailDomains
        }
    }
}
