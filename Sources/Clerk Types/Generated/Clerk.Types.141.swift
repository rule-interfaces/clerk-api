public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommercePriceTransitionDetails: Hashable, Sendable, JSON.Coded {
        public var previousPlan: Clerk.BillingPlan
        public var previousPrice: Clerk.BillingPriceResponse
        public var effectiveAt: Int64
        public var effectiveMode: Clerk.CommercePriceTransitionDetails.EffectiveMode
        public var chargedImmediately: Bool
        public var previousSubscriptionItemStatus: Clerk.CommercePriceTransitionDetails.PreviousSubscriptionItemStatus
        public var previousSubscriptionItemId: String
        public var nextBillingDate: Int64?
        public var immediateCharge: Clerk.CommercePriceTransitionDetails.ImmediateCharge?

        @inline(never)
        public init(
            previousPlan: Clerk.BillingPlan,
            previousPrice: Clerk.BillingPriceResponse,
            effectiveAt: Int64,
            effectiveMode: Clerk.CommercePriceTransitionDetails.EffectiveMode,
            chargedImmediately: Bool,
            previousSubscriptionItemStatus: Clerk.CommercePriceTransitionDetails.PreviousSubscriptionItemStatus,
            previousSubscriptionItemId: String,
            nextBillingDate: Int64? = nil,
            immediateCharge: Clerk.CommercePriceTransitionDetails.ImmediateCharge? = nil
        ) {
            self.previousPlan = previousPlan
            self.previousPrice = previousPrice
            self.effectiveAt = effectiveAt
            self.effectiveMode = effectiveMode
            self.chargedImmediately = chargedImmediately
            self.previousSubscriptionItemStatus = previousSubscriptionItemStatus
            self.previousSubscriptionItemId = previousSubscriptionItemId
            self.nextBillingDate = nextBillingDate
            self.immediateCharge = immediateCharge
        }
    }
}

extension Clerk.CommercePriceTransitionDetails.EffectiveMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "immediate": .immediate
            case "end_of_period": .endOfPeriod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .immediate: "immediate"
        case .endOfPeriod: "end_of_period"
        case .other(let value): value
        }
    }
}

extension Clerk.CommercePriceTransitionDetails.PreviousSubscriptionItemStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "canceled": .canceled
            case "ended": .ended
            case "abandoned": .abandoned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .canceled: "canceled"
        case .ended: "ended"
        case .abandoned: "abandoned"
        case .other(let value): value
        }
    }
}

extension Clerk.CommercePriceTransitionDetails {
    public enum EffectiveMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case immediate
        case endOfPeriod
        case other(String)
    }
}

extension Clerk.CommercePriceTransitionDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ImmediateCharge: Hashable, Sendable, JSON.Coded {
        public var amount: Int64
        public var amountFormatted: String
        public var currency: String
        public var currencySymbol: String

        public init(amount: Int64, amountFormatted: String, currency: String, currencySymbol: String) {
            self.amount = amount
            self.amountFormatted = amountFormatted
            self.currency = currency
            self.currencySymbol = currencySymbol
        }
    }
}

extension Clerk.CommercePriceTransitionDetails {
    public enum PreviousSubscriptionItemStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case canceled
        case ended
        case abandoned
        case other(String)
    }
}
