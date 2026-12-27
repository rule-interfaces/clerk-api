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
    public struct Plans: Plans.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ClerkContracts2.Billing.Plans.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.PaginatedCommercePlanResponse
        }
    }
}

extension ClerkContracts2.Billing.Plans: HTTP.Interface {}

extension ClerkContracts2.Billing.Plans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/plans"
        HTTP.Query.form(ClerkContracts2.Billing.Plans.Request.ListQuery.self)
    }
}

extension ClerkContracts2.Billing.Plans {
    public enum Request {}
}

extension ClerkContracts2.Billing.Plans.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var paginated: Bool?
        public var limit: Int64?
        public var offset: Int64?
        public var payerType: ClerkContracts2.Billing.Plans.Request.ListQuery.PayerType?

        public init(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil, payerType: ClerkContracts2.Billing.Plans.Request.ListQuery.PayerType? = nil) {
            self.paginated = paginated
            self.limit = limit
            self.offset = offset
            self.payerType = payerType
        }
    }
}

extension ClerkContracts2.Billing.Plans.Request.ListQuery.PayerType {
    public var description: String { rawValue }
}

extension ClerkContracts2.Billing.Plans.Request.ListQuery {
    public enum PayerType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case org
    }
}
