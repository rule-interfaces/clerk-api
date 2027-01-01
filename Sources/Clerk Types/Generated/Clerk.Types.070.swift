public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommerceSubscriptionItem: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.CommerceSubscriptionItem.Object
        public var id: String
        public var instanceId: String
        public var status: Clerk.CommerceSubscriptionItem.Status
        public var planPeriod: Clerk.CommerceSubscriptionItem.PlanPeriod
        public var payerId: String
        public var isFreeTrial: Bool
        public var periodStart: Int64
        public var credit: Clerk.CommerceSubscriptionCreditResponse?
        public var credits: Clerk.CommerceSubscriptionItem.Credits?
        public var planId: String?
        public var priceId: String?
        public var plan: Clerk.CommerceSubscriptionItem.Plan?
        public var paymentMethod: Clerk.CommercePaymentMethodResponse?
        public var lifetimePaid: Clerk.CommerceMoneyResponse?
        public var nextPayment: Clerk.CommerceSubscriptionItem.NextPayment?
        public var payer: Clerk.CommercePayerResponse?
        public var periodEnd: Int64?
        public var prorationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?
        public var canceledAt: Int64?
        public var pastDueAt: Int64?
        public var endedAt: Int64?
        public var createdAt: Int64?
        public var updatedAt: Int64?
        public var seats: Clerk.CommerceSubscriptionItem.Seats?
        public var totals: Clerk.CommerceSubscriptionItem.Totals?

        @inline(never)
        public init(
            id: String,
            instanceId: String,
            status: Clerk.CommerceSubscriptionItem.Status,
            planPeriod: Clerk.CommerceSubscriptionItem.PlanPeriod,
            payerId: String,
            isFreeTrial: Bool,
            periodStart: Int64,
            credit: Clerk.CommerceSubscriptionCreditResponse? = nil,
            credits: Clerk.CommerceSubscriptionItem.Credits? = nil,
            planId: String? = nil,
            priceId: String? = nil,
            plan: Clerk.CommerceSubscriptionItem.Plan? = nil,
            paymentMethod: Clerk.CommercePaymentMethodResponse? = nil,
            lifetimePaid: Clerk.CommerceMoneyResponse? = nil,
            nextPayment: Clerk.CommerceSubscriptionItem.NextPayment? = nil,
            payer: Clerk.CommercePayerResponse? = nil,
            periodEnd: Int64? = nil,
            prorationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
            canceledAt: Int64? = nil,
            pastDueAt: Int64? = nil,
            endedAt: Int64? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil,
            seats: Clerk.CommerceSubscriptionItem.Seats? = nil,
            totals: Clerk.CommerceSubscriptionItem.Totals? = nil
        ) {
            self.id = id
            self.instanceId = instanceId
            self.status = status
            self.planPeriod = planPeriod
            self.payerId = payerId
            self.isFreeTrial = isFreeTrial
            self.periodStart = periodStart
            self.credit = credit
            self.credits = credits
            self.planId = planId
            self.priceId = priceId
            self.plan = plan
            self.paymentMethod = paymentMethod
            self.lifetimePaid = lifetimePaid
            self.nextPayment = nextPayment
            self.payer = payer
            self.periodEnd = periodEnd
            self.prorationDate = prorationDate
            self.canceledAt = canceledAt
            self.pastDueAt = pastDueAt
            self.endedAt = endedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.seats = seats
            self.totals = totals
            self.object = .commerceSubscriptionItem
        }

        private init(
            object: Clerk.CommerceSubscriptionItem.Object,
            id: String,
            instanceId: String,
            status: Clerk.CommerceSubscriptionItem.Status,
            planPeriod: Clerk.CommerceSubscriptionItem.PlanPeriod,
            payerId: String,
            isFreeTrial: Bool,
            periodStart: Int64,
            credit: Clerk.CommerceSubscriptionCreditResponse?,
            credits: Clerk.CommerceSubscriptionItem.Credits?,
            planId: String?,
            priceId: String?,
            plan: Clerk.CommerceSubscriptionItem.Plan?,
            paymentMethod: Clerk.CommercePaymentMethodResponse?,
            lifetimePaid: Clerk.CommerceMoneyResponse?,
            nextPayment: Clerk.CommerceSubscriptionItem.NextPayment?,
            payer: Clerk.CommercePayerResponse?,
            periodEnd: Int64?,
            prorationDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?,
            canceledAt: Int64?,
            pastDueAt: Int64?,
            endedAt: Int64?,
            createdAt: Int64?,
            updatedAt: Int64?,
            seats: Clerk.CommerceSubscriptionItem.Seats?,
            totals: Clerk.CommerceSubscriptionItem.Totals?
        ) {
            self.object = object
            self.id = id
            self.instanceId = instanceId
            self.status = status
            self.planPeriod = planPeriod
            self.payerId = payerId
            self.isFreeTrial = isFreeTrial
            self.periodStart = periodStart
            self.credit = credit
            self.credits = credits
            self.planId = planId
            self.priceId = priceId
            self.plan = plan
            self.paymentMethod = paymentMethod
            self.lifetimePaid = lifetimePaid
            self.nextPayment = nextPayment
            self.payer = payer
            self.periodEnd = periodEnd
            self.prorationDate = prorationDate
            self.canceledAt = canceledAt
            self.pastDueAt = pastDueAt
            self.endedAt = endedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.seats = seats
            self.totals = totals
        }
    }
}

extension Clerk.CommerceSubscriptionItem.Object {
    public var description: String { rawValue }
}

extension Clerk.CommerceSubscriptionItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "canceled": .canceled
            case "expired": .expired
            case "ended": .ended
            case "past_due": .pastDue
            case "upcoming": .upcoming
            case "incomplete": .incomplete
            case "abandoned": .abandoned
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .canceled: "canceled"
        case .expired: "expired"
        case .ended: "ended"
        case .pastDue: "past_due"
        case .upcoming: "upcoming"
        case .incomplete: "incomplete"
        case .abandoned: "abandoned"
        case .other(let value): value
        }
    }
}

extension Clerk.CommerceSubscriptionItem.Credits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Proration: Hashable, Sendable, JSON.Coded {
        public var amount: Clerk.CommerceMoneyResponse
        public var cycleDaysRemaining: Int64
        public var cycleDaysTotal: Int64
        public var cycleRemainingPercent: Double

        public init(amount: Clerk.CommerceMoneyResponse, cycleDaysRemaining: Int64, cycleDaysTotal: Int64, cycleRemainingPercent: Double) {
            self.amount = amount
            self.cycleDaysRemaining = cycleDaysRemaining
            self.cycleDaysTotal = cycleDaysTotal
            self.cycleRemainingPercent = cycleRemainingPercent
        }
    }
}

extension Clerk.CommerceSubscriptionItem.Credits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payer: Hashable, Sendable, JSON.Coded {
        public var remainingBalance: Clerk.CommerceMoneyResponse
        public var appliedAmount: Clerk.CommerceMoneyResponse

        public init(remainingBalance: Clerk.CommerceMoneyResponse, appliedAmount: Clerk.CommerceMoneyResponse) {
            self.remainingBalance = remainingBalance
            self.appliedAmount = appliedAmount
        }
    }
}

extension Clerk.CommerceSubscriptionItem.Plan.Object {
    public var description: String { rawValue }
}

extension Clerk.CommerceSubscriptionItem.Plan {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commercePlan = "commerce_plan"
    }
}

extension Clerk.CommerceSubscriptionItem.Plan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fee: Hashable, Sendable, JSON.Coded {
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

extension Clerk.CommerceSubscriptionItem.Plan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnualMonthlyFee: Hashable, Sendable, JSON.Coded {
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

extension Clerk.CommerceSubscriptionItem.Plan {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnualFee: Hashable, Sendable, JSON.Coded {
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

extension Clerk.CommerceSubscriptionItem.PlanPeriod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "month": .month
            case "annual": .annual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .month: "month"
        case .annual: "annual"
        case .other(let value): value
        }
    }
}

extension Clerk.CommerceSubscriptionItem.NextPayment.Totals.Credits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Proration: Hashable, Sendable, JSON.Coded {
        public var amount: Clerk.CommerceMoneyResponse
        public var cycleDaysRemaining: Int64
        public var cycleDaysTotal: Int64
        public var cycleRemainingPercent: Double

        public init(amount: Clerk.CommerceMoneyResponse, cycleDaysRemaining: Int64, cycleDaysTotal: Int64, cycleRemainingPercent: Double) {
            self.amount = amount
            self.cycleDaysRemaining = cycleDaysRemaining
            self.cycleDaysTotal = cycleDaysTotal
            self.cycleRemainingPercent = cycleRemainingPercent
        }
    }
}

extension Clerk.CommerceSubscriptionItem.NextPayment.Totals.Credits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payer: Hashable, Sendable, JSON.Coded {
        public var remainingBalance: Clerk.CommerceMoneyResponse
        public var appliedAmount: Clerk.CommerceMoneyResponse

        public init(remainingBalance: Clerk.CommerceMoneyResponse, appliedAmount: Clerk.CommerceMoneyResponse) {
            self.remainingBalance = remainingBalance
            self.appliedAmount = appliedAmount
        }
    }
}

extension Clerk.CommerceSubscriptionItem.NextPayment.Totals.Discounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Proration: Hashable, Sendable, JSON.Coded {
        public var amount: Clerk.CommerceMoneyResponse
        public var cycleDaysPassed: Int64
        public var cycleDaysTotal: Int64
        public var cyclePassedPercent: Double

        public init(amount: Clerk.CommerceMoneyResponse, cycleDaysPassed: Int64, cycleDaysTotal: Int64, cyclePassedPercent: Double) {
            self.amount = amount
            self.cycleDaysPassed = cycleDaysPassed
            self.cycleDaysTotal = cycleDaysTotal
            self.cyclePassedPercent = cyclePassedPercent
        }
    }
}

extension Clerk.CommerceSubscriptionItem.NextPayment.Totals {
    @Coded(keys: .snake)
    public struct Credits: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.CommerceSubscriptionItem.NextPayment.Totals.Credits.Proration?
        public var payer: Clerk.CommerceSubscriptionItem.NextPayment.Totals.Credits.Payer?

        public init(
            total: Clerk.CommerceMoneyResponse,
            proration: Clerk.CommerceSubscriptionItem.NextPayment.Totals.Credits.Proration? = nil,
            payer: Clerk.CommerceSubscriptionItem.NextPayment.Totals.Credits.Payer? = nil
        ) {
            self.total = total
            self.proration = proration
            self.payer = payer
        }
    }
}

extension Clerk.CommerceSubscriptionItem.NextPayment.Totals {
    @Coded(keys: .snake)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.CommerceSubscriptionItem.NextPayment.Totals.Discounts.Proration?

        public init(total: Clerk.CommerceMoneyResponse, proration: Clerk.CommerceSubscriptionItem.NextPayment.Totals.Discounts.Proration? = nil) {
            self.total = total
            self.proration = proration
        }
    }
}

extension Clerk.CommerceSubscriptionItem.NextPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Amount: Hashable, Sendable, JSON.Coded {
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

extension Clerk.CommerceSubscriptionItem.NextPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totals: Hashable, Sendable, JSON.Coded {
        public var subtotal: Clerk.CommerceMoneyResponse
        public var baseFee: Clerk.CommerceMoneyResponse
        public var taxTotal: Clerk.CommerceMoneyResponse
        public var grandTotal: Clerk.CommerceMoneyResponse
        public var perUnitTotals: [Clerk.CommercePerUnitTotal]?
        public var credits: Clerk.CommerceSubscriptionItem.NextPayment.Totals.Credits?
        public var discounts: Clerk.CommerceSubscriptionItem.NextPayment.Totals.Discounts?

        @inline(never)
        public init(
            subtotal: Clerk.CommerceMoneyResponse,
            baseFee: Clerk.CommerceMoneyResponse,
            taxTotal: Clerk.CommerceMoneyResponse,
            grandTotal: Clerk.CommerceMoneyResponse,
            perUnitTotals: [Clerk.CommercePerUnitTotal]? = nil,
            credits: Clerk.CommerceSubscriptionItem.NextPayment.Totals.Credits? = nil,
            discounts: Clerk.CommerceSubscriptionItem.NextPayment.Totals.Discounts? = nil
        ) {
            self.subtotal = subtotal
            self.baseFee = baseFee
            self.taxTotal = taxTotal
            self.grandTotal = grandTotal
            self.perUnitTotals = perUnitTotals
            self.credits = credits
            self.discounts = discounts
        }
    }
}

extension Clerk.CommerceSubscriptionItem.Totals.Credits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Proration: Hashable, Sendable, JSON.Coded {
        public var amount: Clerk.CommerceMoneyResponse
        public var cycleDaysRemaining: Int64
        public var cycleDaysTotal: Int64
        public var cycleRemainingPercent: Double

        public init(amount: Clerk.CommerceMoneyResponse, cycleDaysRemaining: Int64, cycleDaysTotal: Int64, cycleRemainingPercent: Double) {
            self.amount = amount
            self.cycleDaysRemaining = cycleDaysRemaining
            self.cycleDaysTotal = cycleDaysTotal
            self.cycleRemainingPercent = cycleRemainingPercent
        }
    }
}

extension Clerk.CommerceSubscriptionItem.Totals.Credits {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payer: Hashable, Sendable, JSON.Coded {
        public var remainingBalance: Clerk.CommerceMoneyResponse
        public var appliedAmount: Clerk.CommerceMoneyResponse

        public init(remainingBalance: Clerk.CommerceMoneyResponse, appliedAmount: Clerk.CommerceMoneyResponse) {
            self.remainingBalance = remainingBalance
            self.appliedAmount = appliedAmount
        }
    }
}

extension Clerk.CommerceSubscriptionItem.Totals.Discounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Proration: Hashable, Sendable, JSON.Coded {
        public var amount: Clerk.CommerceMoneyResponse
        public var cycleDaysPassed: Int64
        public var cycleDaysTotal: Int64
        public var cyclePassedPercent: Double

        public init(amount: Clerk.CommerceMoneyResponse, cycleDaysPassed: Int64, cycleDaysTotal: Int64, cyclePassedPercent: Double) {
            self.amount = amount
            self.cycleDaysPassed = cycleDaysPassed
            self.cycleDaysTotal = cycleDaysTotal
            self.cyclePassedPercent = cyclePassedPercent
        }
    }
}

extension Clerk.CommerceSubscriptionItem.Totals {
    @Coded(keys: .snake)
    public struct Credits: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.CommerceSubscriptionItem.Totals.Credits.Proration?
        public var payer: Clerk.CommerceSubscriptionItem.Totals.Credits.Payer?

        public init(total: Clerk.CommerceMoneyResponse, proration: Clerk.CommerceSubscriptionItem.Totals.Credits.Proration? = nil, payer: Clerk.CommerceSubscriptionItem.Totals.Credits.Payer? = nil) {
            self.total = total
            self.proration = proration
            self.payer = payer
        }
    }
}

extension Clerk.CommerceSubscriptionItem.Totals {
    @Coded(keys: .snake)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.CommerceSubscriptionItem.Totals.Discounts.Proration?

        public init(total: Clerk.CommerceMoneyResponse, proration: Clerk.CommerceSubscriptionItem.Totals.Discounts.Proration? = nil) {
            self.total = total
            self.proration = proration
        }
    }
}

extension Clerk.CommerceSubscriptionItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commerceSubscriptionItem = "commerce_subscription_item"
    }
}

extension Clerk.CommerceSubscriptionItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case canceled
        case expired
        case ended
        case pastDue
        case upcoming
        case incomplete
        case abandoned
        case other(String)
    }
}

extension Clerk.CommerceSubscriptionItem {
    @Coded(keys: .snake)
    public struct Credits: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.CommerceSubscriptionItem.Credits.Proration?
        public var payer: Clerk.CommerceSubscriptionItem.Credits.Payer?

        public init(total: Clerk.CommerceMoneyResponse, proration: Clerk.CommerceSubscriptionItem.Credits.Proration? = nil, payer: Clerk.CommerceSubscriptionItem.Credits.Payer? = nil) {
            self.total = total
            self.proration = proration
            self.payer = payer
        }
    }
}

extension Clerk.CommerceSubscriptionItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plan: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.CommerceSubscriptionItem.Plan.Object
        public var id: String
        public var name: String
        public var productId: String
        public var isDefault: Bool
        public var isRecurring: Bool
        public var publiclyVisible: Bool
        public var hasBaseFee: Bool
        public var forPayerType: String
        public var slug: String
        public var freeTrialEnabled: Bool
        public var fee: Clerk.CommerceSubscriptionItem.Plan.Fee?
        public var annualMonthlyFee: Clerk.CommerceSubscriptionItem.Plan.AnnualMonthlyFee?
        public var annualFee: Clerk.CommerceSubscriptionItem.Plan.AnnualFee?
        public var description: String?
        public var avatarUrl: String?
        public var features: [Clerk.FeatureResponse]?
        public var freeTrialDays: Int64?
        public var unitPrices: [Clerk.CommercePlanUnitPrice]?

        public init(
            id: String,
            name: String,
            productId: String,
            isDefault: Bool,
            isRecurring: Bool,
            publiclyVisible: Bool,
            hasBaseFee: Bool,
            forPayerType: String,
            slug: String,
            freeTrialEnabled: Bool,
            fee: Clerk.CommerceSubscriptionItem.Plan.Fee? = nil,
            annualMonthlyFee: Clerk.CommerceSubscriptionItem.Plan.AnnualMonthlyFee? = nil,
            annualFee: Clerk.CommerceSubscriptionItem.Plan.AnnualFee? = nil,
            description: String? = nil,
            avatarUrl: String? = nil,
            features: [Clerk.FeatureResponse]? = nil,
            freeTrialDays: Int64? = nil,
            unitPrices: [Clerk.CommercePlanUnitPrice]? = nil
        ) {
            self.id = id
            self.name = name
            self.productId = productId
            self.isDefault = isDefault
            self.isRecurring = isRecurring
            self.publiclyVisible = publiclyVisible
            self.hasBaseFee = hasBaseFee
            self.forPayerType = forPayerType
            self.slug = slug
            self.freeTrialEnabled = freeTrialEnabled
            self.fee = fee
            self.annualMonthlyFee = annualMonthlyFee
            self.annualFee = annualFee
            self.description = description
            self.avatarUrl = avatarUrl
            self.features = features
            self.freeTrialDays = freeTrialDays
            self.unitPrices = unitPrices
            self.object = .commercePlan
        }

        private init(
            object: Clerk.CommerceSubscriptionItem.Plan.Object,
            id: String,
            name: String,
            productId: String,
            isDefault: Bool,
            isRecurring: Bool,
            publiclyVisible: Bool,
            hasBaseFee: Bool,
            forPayerType: String,
            slug: String,
            freeTrialEnabled: Bool,
            fee: Clerk.CommerceSubscriptionItem.Plan.Fee?,
            annualMonthlyFee: Clerk.CommerceSubscriptionItem.Plan.AnnualMonthlyFee?,
            annualFee: Clerk.CommerceSubscriptionItem.Plan.AnnualFee?,
            description: String?,
            avatarUrl: String?,
            features: [Clerk.FeatureResponse]?,
            freeTrialDays: Int64?,
            unitPrices: [Clerk.CommercePlanUnitPrice]?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.productId = productId
            self.isDefault = isDefault
            self.isRecurring = isRecurring
            self.publiclyVisible = publiclyVisible
            self.hasBaseFee = hasBaseFee
            self.forPayerType = forPayerType
            self.slug = slug
            self.freeTrialEnabled = freeTrialEnabled
            self.fee = fee
            self.annualMonthlyFee = annualMonthlyFee
            self.annualFee = annualFee
            self.description = description
            self.avatarUrl = avatarUrl
            self.features = features
            self.freeTrialDays = freeTrialDays
            self.unitPrices = unitPrices
        }
    }
}

extension Clerk.CommerceSubscriptionItem {
    public enum PlanPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case month
        case annual
        case other(String)
    }
}

extension Clerk.CommerceSubscriptionItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextPayment: Hashable, Sendable, JSON.Coded {
        public var amount: Clerk.CommerceSubscriptionItem.NextPayment.Amount?
        public var date: Int64?
        public var perUnitTotals: [Clerk.CommercePerUnitTotal]?
        public var totals: Clerk.CommerceSubscriptionItem.NextPayment.Totals?

        @inline(never)
        public init(
            amount: Clerk.CommerceSubscriptionItem.NextPayment.Amount? = nil,
            date: Int64? = nil,
            perUnitTotals: [Clerk.CommercePerUnitTotal]? = nil,
            totals: Clerk.CommerceSubscriptionItem.NextPayment.Totals? = nil
        ) {
            self.amount = amount
            self.date = date
            self.perUnitTotals = perUnitTotals
            self.totals = totals
        }
    }
}

extension Clerk.CommerceSubscriptionItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Seats: Hashable, Sendable, JSON.Coded {
        public var quantity: Int64?
        public var tiers: [Clerk.SubscriptionPerUnitTotalTier]?

        public init(quantity: Int64? = nil, tiers: [Clerk.SubscriptionPerUnitTotalTier]? = nil) {
            self.quantity = quantity
            self.tiers = tiers
        }
    }
}

extension Clerk.CommerceSubscriptionItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totals: Hashable, Sendable, JSON.Coded {
        public var subtotal: Clerk.CommerceMoneyResponse
        public var baseFee: Clerk.CommerceMoneyResponse
        public var taxTotal: Clerk.CommerceMoneyResponse
        public var grandTotal: Clerk.CommerceMoneyResponse
        public var perUnitTotals: [Clerk.SubscriptionPerUnitTotal]?
        public var credits: Clerk.CommerceSubscriptionItem.Totals.Credits?
        public var discounts: Clerk.CommerceSubscriptionItem.Totals.Discounts?

        @inline(never)
        public init(
            subtotal: Clerk.CommerceMoneyResponse,
            baseFee: Clerk.CommerceMoneyResponse,
            taxTotal: Clerk.CommerceMoneyResponse,
            grandTotal: Clerk.CommerceMoneyResponse,
            perUnitTotals: [Clerk.SubscriptionPerUnitTotal]? = nil,
            credits: Clerk.CommerceSubscriptionItem.Totals.Credits? = nil,
            discounts: Clerk.CommerceSubscriptionItem.Totals.Discounts? = nil
        ) {
            self.subtotal = subtotal
            self.baseFee = baseFee
            self.taxTotal = taxTotal
            self.grandTotal = grandTotal
            self.perUnitTotals = perUnitTotals
            self.credits = credits
            self.discounts = discounts
        }
    }
}
