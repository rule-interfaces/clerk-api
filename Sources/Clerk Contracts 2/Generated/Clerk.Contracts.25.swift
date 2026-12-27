public import Clerk_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ClerkContracts2.Billing {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SubscriptionItems: SubscriptionItems.Interface, Sendable {
        public protocol Interface {
            var discounts: ClerkContracts2.Billing.SubscriptionItems.Discounts { get }
            func list(_ query: ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.PaginatedCommerceSubscriptionItemResponse
            func cancel(subscriptionItemId: String, _ query: ClerkContracts2.Billing.SubscriptionItems.Request.CancelQuery) async throws(Clerk.Failure) -> Clerk.CommerceSubscriptionItem
            func extendFreeTrial(subscriptionItemId: String, _ request: ClerkContracts2.Billing.SubscriptionItems.Request.ExtendFreeTrial) async throws(Clerk.Failure) -> Clerk.BillingSubscriptionItem
            func priceTransition(
                subscriptionItemId: String,
                _ request: ClerkContracts2.Billing.SubscriptionItems.Request.PriceTransition
            ) async throws(Clerk.Failure) -> Clerk.CommercePriceTransitionResponse
        }
    }
}

extension ClerkContracts2.Billing.SubscriptionItems: HTTP.Interface {}

extension ClerkContracts2.Billing.SubscriptionItems.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/billing/subscription_items"
        HTTP.Query.form(ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery.self)
    }
}

extension ClerkContracts2.Billing.SubscriptionItems.Cancel: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/billing/subscription_items"
        \.subscriptionItemId
        HTTP.Query.form(ClerkContracts2.Billing.SubscriptionItems.Request.CancelQuery.self)
    }
}

extension ClerkContracts2.Billing.SubscriptionItems.ExtendFreeTrial: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/subscription_items"
        \.subscriptionItemId
        "extend_free_trial"
        HTTP.Body.json(ClerkContracts2.Billing.SubscriptionItems.Request.ExtendFreeTrial.self)
    }
}

extension ClerkContracts2.Billing.SubscriptionItems.PriceTransition: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/billing/subscription_items"
        \.subscriptionItemId
        "price_transition"
        HTTP.Body.json(ClerkContracts2.Billing.SubscriptionItems.Request.PriceTransition.self)
    }
}

extension ClerkContracts2.Billing.SubscriptionItems {
    public enum Request {}
}

extension ClerkContracts2.Billing.SubscriptionItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var paginated: Bool?
        public var limit: Int64?
        public var offset: Int64?
        public var status: ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery.Status?
        public var payerType: ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery.PayerType?
        public var planId: String?
        public var includeFree: Bool?
        public var query: String?

        public init(
            paginated: Bool? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            status: ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery.Status? = nil,
            payerType: ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery.PayerType? = nil,
            planId: String? = nil,
            includeFree: Bool? = nil,
            query: String? = nil
        ) {
            self.paginated = paginated
            self.limit = limit
            self.offset = offset
            self.status = status
            self.payerType = payerType
            self.planId = planId
            self.includeFree = includeFree
            self.query = query
        }
    }
}

extension ClerkContracts2.Billing.SubscriptionItems.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CancelQuery: Hashable, Sendable, Form.Coded {
        public var endNow: Bool?

        public init(endNow: Bool? = nil) {
            self.endNow = endNow
        }
    }
}

extension ClerkContracts2.Billing.SubscriptionItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExtendFreeTrial: Hashable, Sendable, JSON.Coded {
        public var extendTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(extendTo: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.extendTo = extendTo
        }
    }
}

extension ClerkContracts2.Billing.SubscriptionItems.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PriceTransition: Hashable, Sendable, JSON.Coded {
        public var fromPriceId: String
        public var toPriceId: String

        public init(fromPriceId: String, toPriceId: String) {
            self.fromPriceId = fromPriceId
            self.toPriceId = toPriceId
        }
    }
}

extension ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery.PayerType {
    public var description: String { rawValue }
}

extension ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case ended
        case pastDue = "past_due"
        case upcoming
        case freeTrial = "free_trial"
    }
}

extension ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery {
    public enum PayerType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case org
    }
}
