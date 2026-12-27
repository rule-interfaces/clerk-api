public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestingTokens: TestingTokens.Interface, Sendable {
        public protocol Interface {
            func create() async throws(Clerk.Failure) -> Clerk.TestingToken
        }
    }
}

extension ClerkContracts2.TestingTokens: HTTP.Interface {}

extension ClerkContracts2.TestingTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/testing_tokens"
    }
}
