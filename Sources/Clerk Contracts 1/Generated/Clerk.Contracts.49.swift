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
    public struct Communication: Communication.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Clerk.Failure) -> Clerk.InstanceCommunication
            func update(_ request: ClerkContracts1.Instance.Communication.Request.Update) async throws(Clerk.Failure) -> Clerk.InstanceCommunication
        }
    }
}

extension ClerkContracts1.Instance.Communication: HTTP.Interface {}

extension ClerkContracts1.Instance.Communication.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/instance/communication"
    }
}

extension ClerkContracts1.Instance.Communication.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/instance/communication"
        HTTP.Body.json(ClerkContracts1.Instance.Communication.Request.Update.self)
    }
}

extension ClerkContracts1.Instance.Communication {
    public enum Request {}
}

extension ClerkContracts1.Instance.Communication.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var blockedCountryCodes: [String]?

        public init(blockedCountryCodes: [String]? = nil) {
            self.blockedCountryCodes = blockedCountryCodes
        }
    }
}
