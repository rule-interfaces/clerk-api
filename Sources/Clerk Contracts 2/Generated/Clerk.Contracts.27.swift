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

extension ClerkContracts2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Statements: Statements.Interface, Sendable {
        public protocol Interface {
            var paymentAttempts: ClerkContracts2.Billing.Statements.PaymentAttempts { get }
            func list(_ query: ClerkContracts2.Billing.Statements.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.PaginatedBillingStatementResponse
            func get(statementId: String) async throws(Clerk.Failure) -> Clerk.BillingStatement
        }
    }
}

extension ClerkContracts2.Billing.Statements: HTTP.Interface {}

extension ClerkContracts2.Billing.Statements.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/statements"
        HTTP.Query.form(ClerkContracts2.Billing.Statements.Request.ListQuery.self)
    }
}

extension ClerkContracts2.Billing.Statements.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/statements"
        \.statementId
    }
}

extension ClerkContracts2.Billing.Statements {
    public enum Request {}
}

extension ClerkContracts2.Billing.Statements.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var paginated: Bool?
        public var limit: Int64?
        public var offset: Int64?

        public init(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.paginated = paginated
            self.limit = limit
            self.offset = offset
        }
    }
}
