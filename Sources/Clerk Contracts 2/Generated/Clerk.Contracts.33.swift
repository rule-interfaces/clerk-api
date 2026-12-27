public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts2.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ClerkContracts2.Logs.Schemas.Request.GetQuery) async throws(Clerk.Failure) -> Clerk.LogSchema
        }
    }
}

extension ClerkContracts2.Logs.Schemas: HTTP.Interface {}

extension ClerkContracts2.Logs.Schemas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/logs/schemas"
        HTTP.Query.form(ClerkContracts2.Logs.Schemas.Request.GetQuery.self)
    }
}

extension ClerkContracts2.Logs.Schemas {
    public enum Request {}
}

extension ClerkContracts2.Logs.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var type: String

        public init(type: String) {
            self.type = type
        }
    }
}
