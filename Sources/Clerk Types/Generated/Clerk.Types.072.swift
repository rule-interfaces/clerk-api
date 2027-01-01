public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommercePriceTransitionResponse: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.CommercePriceTransitionResponse.Object
        public var subscriptionItem: Clerk.Indirect<Clerk.BillingSubscriptionItem>
        public var transition: Clerk.CommercePriceTransitionDetails

        @inline(never)
        public init(subscriptionItem: Clerk.Indirect<Clerk.BillingSubscriptionItem>, transition: Clerk.CommercePriceTransitionDetails) {
            self.subscriptionItem = subscriptionItem
            self.transition = transition
            self.object = .commercePriceTransition
        }

        private init(object: Clerk.CommercePriceTransitionResponse.Object, subscriptionItem: Clerk.Indirect<Clerk.BillingSubscriptionItem>, transition: Clerk.CommercePriceTransitionDetails) {
            self.object = object
            self.subscriptionItem = subscriptionItem
            self.transition = transition
        }
    }
}

extension Clerk.CommercePriceTransitionResponse.Object {
    public var description: String { rawValue }
}

extension Clerk.CommercePriceTransitionResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commercePriceTransition = "commerce_price_transition"
    }
}
