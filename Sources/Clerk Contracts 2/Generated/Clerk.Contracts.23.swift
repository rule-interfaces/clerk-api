public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Prices: Prices.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ClerkContracts2.Billing.Prices.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.PaginatedBillingPriceResponse
            func create(_ request: ClerkContracts2.Billing.Prices.Request.Create) async throws(Clerk.Failure) -> Clerk.BillingPriceResponse
        }
    }
}

extension ClerkContracts2.Billing.Prices: HTTP.Interface {}

extension ClerkContracts2.Billing.Prices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/prices"
        HTTP.Query.form(ClerkContracts2.Billing.Prices.Request.ListQuery.self)
    }
}

extension ClerkContracts2.Billing.Prices.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/prices"
        HTTP.Body.json(ClerkContracts2.Billing.Prices.Request.Create.self)
    }
}

extension ClerkContracts2.Billing.Prices {
    public enum Request {}
}

extension ClerkContracts2.Billing.Prices.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var paginated: Bool?
        public var limit: Int64?
        public var offset: Int64?
        public var planId: String?

        public init(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil, planId: String? = nil) {
            self.paginated = paginated
            self.limit = limit
            self.offset = offset
            self.planId = planId
        }
    }
}

extension ClerkContracts2.Billing.Prices.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var planId: String
        public var currency: String?
        public var amount: Int64?
        public var annualMonthlyAmount: Int64?
        public var description: String?
        public var supportedBillingPeriods: ClerkContracts2.Billing.Prices.Request.Create.SupportedBillingPeriods?

        public init(
            planId: String,
            currency: String? = nil,
            amount: Int64? = nil,
            annualMonthlyAmount: Int64? = nil,
            description: String? = nil,
            supportedBillingPeriods: ClerkContracts2.Billing.Prices.Request.Create.SupportedBillingPeriods? = nil
        ) {
            self.planId = planId
            self.currency = currency
            self.amount = amount
            self.annualMonthlyAmount = annualMonthlyAmount
            self.description = description
            self.supportedBillingPeriods = supportedBillingPeriods
        }
    }
}

extension ClerkContracts2.Billing.Prices.Request.Create.SupportedBillingPeriods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "month": .month
            case "annual": .annual
            case "both": .both
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .month: "month"
        case .annual: "annual"
        case .both: "both"
        case .other(let value): value
        }
    }
}

extension ClerkContracts2.Billing.Prices.Request.Create {
    public enum SupportedBillingPeriods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case month
        case annual
        case both
        case other(String)
    }
}
