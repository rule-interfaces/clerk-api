public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Clients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ClerkContracts1.Clients.Verify.Request.Create) async throws(Clerk.Failure) -> Clerk.Client
        }
    }
}

extension ClerkContracts1.Clients.Verify: HTTP.Interface {}

extension ClerkContracts1.Clients.Verify.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/clients/verify"
        HTTP.Body.json(ClerkContracts1.Clients.Verify.Request.Create.self)
    }
}

extension ClerkContracts1.Clients.Verify {
    public enum Request {}
}

extension ClerkContracts1.Clients.Verify.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
