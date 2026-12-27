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
    public struct SignUps: SignUps.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(Clerk.Failure) -> Clerk.SignUp
            func update(id: String, _ request: ClerkContracts2.SignUps.Request.Update) async throws(Clerk.Failure) -> Clerk.SignUp
        }
    }
}

extension ClerkContracts2.SignUps: HTTP.Interface {}

extension ClerkContracts2.SignUps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sign_ups"
        \.id
    }
}

extension ClerkContracts2.SignUps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/sign_ups"
        \.id
        HTTP.Body.json(ClerkContracts2.SignUps.Request.Update.self)
    }
}

extension ClerkContracts2.SignUps {
    public enum Request {}
}

extension ClerkContracts2.SignUps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var externalId: String?
        public var customAction: Bool?

        public init(externalId: String? = nil, customAction: Bool? = nil) {
            self.externalId = externalId
            self.customAction = customAction
        }
    }
}
