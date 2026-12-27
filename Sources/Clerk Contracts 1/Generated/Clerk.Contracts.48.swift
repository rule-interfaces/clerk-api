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
    public struct Protect: Protect.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Clerk.Failure) -> Clerk.InstanceProtect
            func update(_ request: ClerkContracts1.Instance.Protect.Request.Update) async throws(Clerk.Failure) -> Clerk.InstanceProtect
        }
    }
}

extension ClerkContracts1.Instance.Protect: HTTP.Interface {}

extension ClerkContracts1.Instance.Protect.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/instance/protect"
    }
}

extension ClerkContracts1.Instance.Protect.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/instance/protect"
        HTTP.Body.json(ClerkContracts1.Instance.Protect.Request.Update.self)
    }
}

extension ClerkContracts1.Instance.Protect {
    public enum Request {}
}

extension ClerkContracts1.Instance.Protect.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var rulesEnabled: Bool?

        public init(rulesEnabled: Bool? = nil) {
            self.rulesEnabled = rulesEnabled
        }
    }
}
