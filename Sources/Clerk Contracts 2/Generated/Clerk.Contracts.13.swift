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

extension ClerkContracts2.EnterpriseConnections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TestRuns: TestRuns.Interface, Sendable {
        public protocol Interface {
            func list(enterpriseConnectionId: String, _ query: ClerkContracts2.EnterpriseConnections.TestRuns.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.EnterpriseConnectionTestRuns
            func create(enterpriseConnectionId: String) async throws(Clerk.Failure) -> Clerk.EnterpriseConnectionTestRunResponse
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.TestRuns: HTTP.Interface {}

extension ClerkContracts2.EnterpriseConnections.TestRuns.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/enterprise_connections"
        \.enterpriseConnectionId
        "test_runs"
        HTTP.Query.form(ClerkContracts2.EnterpriseConnections.TestRuns.Request.ListQuery.self)
    }
}

extension ClerkContracts2.EnterpriseConnections.TestRuns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/enterprise_connections"
        \.enterpriseConnectionId
        "test_runs"
    }
}

extension ClerkContracts2.EnterpriseConnections.TestRuns {
    public enum Request {}
}

extension ClerkContracts2.EnterpriseConnections.TestRuns.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: [ClerkContracts2.EnterpriseConnections.TestRuns.Request.ListQuery.Status]?
        public var limit: Int64?
        public var offset: Int64?

        public init(status: [ClerkContracts2.EnterpriseConnections.TestRuns.Request.ListQuery.Status]? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.status = status
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.TestRuns.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ClerkContracts2.EnterpriseConnections.TestRuns.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case success
        case failed
    }
}
