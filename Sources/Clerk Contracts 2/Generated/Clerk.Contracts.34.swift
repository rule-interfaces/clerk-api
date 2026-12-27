public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts2.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Types: Types.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Clerk.Failure) -> Clerk.LogSchemaList
        }
    }
}

extension ClerkContracts2.Logs.Types: HTTP.Interface {}

extension ClerkContracts2.Logs.Types.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/logs/types"
    }
}
