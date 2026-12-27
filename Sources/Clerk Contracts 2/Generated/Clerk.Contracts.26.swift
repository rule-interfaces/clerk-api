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

extension ClerkContracts2.Billing.Statements {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PaymentAttempts: PaymentAttempts.Interface, Sendable {
        public protocol Interface {
            func list(statementId: String, _ query: ClerkContracts2.Billing.Statements.PaymentAttempts.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.PaginatedBillingPaymentAttemptResponse
        }
    }
}

extension ClerkContracts2.Billing.Statements.PaymentAttempts: HTTP.Interface {}

extension ClerkContracts2.Billing.Statements.PaymentAttempts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/statements"
        \.statementId
        "payment_attempts"
        HTTP.Query.form(ClerkContracts2.Billing.Statements.PaymentAttempts.Request.ListQuery.self)
    }
}

extension ClerkContracts2.Billing.Statements.PaymentAttempts {
    public enum Request {}
}

extension ClerkContracts2.Billing.Statements.PaymentAttempts.Request {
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
