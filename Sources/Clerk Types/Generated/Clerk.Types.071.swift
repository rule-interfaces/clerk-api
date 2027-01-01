public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingSubscriptionItem: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.BillingSubscriptionItem.Object
        public var id: String
        public var instanceId: String
        public var status: Clerk.BillingSubscriptionItem.Status
        public var planId: String
        public var planPeriod: Clerk.BillingSubscriptionItem.PlanPeriod
        public var paymentSourceId: String
        public var payerId: String
        public var isFreeTrial: Bool
        public var prorationDate: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var credit: Clerk.BillingSubscriptionItem.Credit?
        public var priceId: String?
        public var plan: Clerk.BillingSubscriptionItem.Plan?
        public var paymentSource: Clerk.BillingSubscriptionItem.PaymentSource?
        public var lifetimePaid: Clerk.BillingSubscriptionItem.LifetimePaid?
        public var amount: Clerk.BillingSubscriptionItem.Amount?
        public var nextInvoice: Clerk.BillingSubscriptionItem.NextInvoice?
        public var nextPayment: Clerk.BillingSubscriptionItem.NextPayment?
        public var payer: Clerk.BillingSubscriptionItem.Payer?
        public var periodStart: Int64?
        public var periodEnd: Int64?
        public var canceledAt: Int64?
        public var pastDueAt: Int64?
        public var endedAt: Int64?

        @inline(never)
        public init(
            id: String,
            instanceId: String,
            status: Clerk.BillingSubscriptionItem.Status,
            planId: String,
            planPeriod: Clerk.BillingSubscriptionItem.PlanPeriod,
            paymentSourceId: String,
            payerId: String,
            isFreeTrial: Bool,
            prorationDate: String,
            createdAt: Int64,
            updatedAt: Int64,
            credit: Clerk.BillingSubscriptionItem.Credit? = nil,
            priceId: String? = nil,
            plan: Clerk.BillingSubscriptionItem.Plan? = nil,
            paymentSource: Clerk.BillingSubscriptionItem.PaymentSource? = nil,
            lifetimePaid: Clerk.BillingSubscriptionItem.LifetimePaid? = nil,
            amount: Clerk.BillingSubscriptionItem.Amount? = nil,
            nextInvoice: Clerk.BillingSubscriptionItem.NextInvoice? = nil,
            nextPayment: Clerk.BillingSubscriptionItem.NextPayment? = nil,
            payer: Clerk.BillingSubscriptionItem.Payer? = nil,
            periodStart: Int64? = nil,
            periodEnd: Int64? = nil,
            canceledAt: Int64? = nil,
            pastDueAt: Int64? = nil,
            endedAt: Int64? = nil
        ) {
            self.id = id
            self.instanceId = instanceId
            self.status = status
            self.planId = planId
            self.planPeriod = planPeriod
            self.paymentSourceId = paymentSourceId
            self.payerId = payerId
            self.isFreeTrial = isFreeTrial
            self.prorationDate = prorationDate
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.credit = credit
            self.priceId = priceId
            self.plan = plan
            self.paymentSource = paymentSource
            self.lifetimePaid = lifetimePaid
            self.amount = amount
            self.nextInvoice = nextInvoice
            self.nextPayment = nextPayment
            self.payer = payer
            self.periodStart = periodStart
            self.periodEnd = periodEnd
            self.canceledAt = canceledAt
            self.pastDueAt = pastDueAt
            self.endedAt = endedAt
            self.object = .commerceSubscriptionItem
        }

        private init(
            object: Clerk.BillingSubscriptionItem.Object,
            id: String,
            instanceId: String,
            status: Clerk.BillingSubscriptionItem.Status,
            planId: String,
            planPeriod: Clerk.BillingSubscriptionItem.PlanPeriod,
            paymentSourceId: String,
            payerId: String,
            isFreeTrial: Bool,
            prorationDate: String,
            createdAt: Int64,
            updatedAt: Int64,
            credit: Clerk.BillingSubscriptionItem.Credit?,
            priceId: String?,
            plan: Clerk.BillingSubscriptionItem.Plan?,
            paymentSource: Clerk.BillingSubscriptionItem.PaymentSource?,
            lifetimePaid: Clerk.BillingSubscriptionItem.LifetimePaid?,
            amount: Clerk.BillingSubscriptionItem.Amount?,
            nextInvoice: Clerk.BillingSubscriptionItem.NextInvoice?,
            nextPayment: Clerk.BillingSubscriptionItem.NextPayment?,
            payer: Clerk.BillingSubscriptionItem.Payer?,
            periodStart: Int64?,
            periodEnd: Int64?,
            canceledAt: Int64?,
            pastDueAt: Int64?,
            endedAt: Int64?
        ) {
            self.object = object
            self.id = id
            self.instanceId = instanceId
            self.status = status
            self.planId = planId
            self.planPeriod = planPeriod
            self.paymentSourceId = paymentSourceId
            self.payerId = payerId
            self.isFreeTrial = isFreeTrial
            self.prorationDate = prorationDate
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.credit = credit
            self.priceId = priceId
            self.plan = plan
            self.paymentSource = paymentSource
            self.lifetimePaid = lifetimePaid
            self.amount = amount
            self.nextInvoice = nextInvoice
            self.nextPayment = nextPayment
            self.payer = payer
            self.periodStart = periodStart
            self.periodEnd = periodEnd
            self.canceledAt = canceledAt
            self.pastDueAt = pastDueAt
            self.endedAt = endedAt
        }
    }
}

extension Clerk.BillingSubscriptionItem.Object {
    public var description: String { rawValue }
}

extension Clerk.BillingSubscriptionItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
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
        case .ended: "ended"
        case .pastDue: "past_due"
        case .upcoming: "upcoming"
        case .incomplete: "incomplete"
        case .abandoned: "abandoned"
        case .other(let value): value
        }
    }
}

extension Clerk.BillingSubscriptionItem.Credit {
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

extension Clerk.BillingSubscriptionItem.Plan.Object {
    public var description: String { rawValue }
}

extension Clerk.BillingSubscriptionItem.Plan {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commercePlan = "commerce_plan"
    }
}

extension Clerk.BillingSubscriptionItem.Plan {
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

extension Clerk.BillingSubscriptionItem.Plan {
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

extension Clerk.BillingSubscriptionItem.Plan {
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

extension Clerk.BillingSubscriptionItem.PlanPeriod {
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

extension Clerk.BillingSubscriptionItem.PaymentSource.Object {
    public var description: String { rawValue }
}

extension Clerk.BillingSubscriptionItem.PaymentSource.PaymentMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "card": .card
            case "apple_pay": .applePay
            case "google_pay": .googlePay
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .card: "card"
        case .applePay: "apple_pay"
        case .googlePay: "google_pay"
        case .other(let value): value
        }
    }
}

extension Clerk.BillingSubscriptionItem.PaymentSource.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disconnected": .disconnected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disconnected: "disconnected"
        case .other(let value): value
        }
    }
}

extension Clerk.BillingSubscriptionItem.PaymentSource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commerceSource = "commerce_source"
    }
}

extension Clerk.BillingSubscriptionItem.PaymentSource {
    public enum PaymentMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case card
        case applePay
        case googlePay
        case other(String)
    }
}

extension Clerk.BillingSubscriptionItem.PaymentSource {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disconnected
        case other(String)
    }
}

extension Clerk.BillingSubscriptionItem.NextInvoice.Totals.Credits {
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

extension Clerk.BillingSubscriptionItem.NextInvoice.Totals.Credits {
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

extension Clerk.BillingSubscriptionItem.NextInvoice.Totals.Discounts {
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

extension Clerk.BillingSubscriptionItem.NextInvoice.Totals {
    @Coded(keys: .snake)
    public struct Credits: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.BillingSubscriptionItem.NextInvoice.Totals.Credits.Proration?
        public var payer: Clerk.BillingSubscriptionItem.NextInvoice.Totals.Credits.Payer?

        public init(
            total: Clerk.CommerceMoneyResponse,
            proration: Clerk.BillingSubscriptionItem.NextInvoice.Totals.Credits.Proration? = nil,
            payer: Clerk.BillingSubscriptionItem.NextInvoice.Totals.Credits.Payer? = nil
        ) {
            self.total = total
            self.proration = proration
            self.payer = payer
        }
    }
}

extension Clerk.BillingSubscriptionItem.NextInvoice.Totals {
    @Coded(keys: .snake)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.BillingSubscriptionItem.NextInvoice.Totals.Discounts.Proration?

        public init(total: Clerk.CommerceMoneyResponse, proration: Clerk.BillingSubscriptionItem.NextInvoice.Totals.Discounts.Proration? = nil) {
            self.total = total
            self.proration = proration
        }
    }
}

extension Clerk.BillingSubscriptionItem.NextInvoice {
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

extension Clerk.BillingSubscriptionItem.NextInvoice {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totals: Hashable, Sendable, JSON.Coded {
        public var subtotal: Clerk.CommerceMoneyResponse
        public var baseFee: Clerk.CommerceMoneyResponse
        public var taxTotal: Clerk.CommerceMoneyResponse
        public var grandTotal: Clerk.CommerceMoneyResponse
        public var perUnitTotals: [Clerk.CommercePerUnitTotal]?
        public var credits: Clerk.BillingSubscriptionItem.NextInvoice.Totals.Credits?
        public var discounts: Clerk.BillingSubscriptionItem.NextInvoice.Totals.Discounts?

        @inline(never)
        public init(
            subtotal: Clerk.CommerceMoneyResponse,
            baseFee: Clerk.CommerceMoneyResponse,
            taxTotal: Clerk.CommerceMoneyResponse,
            grandTotal: Clerk.CommerceMoneyResponse,
            perUnitTotals: [Clerk.CommercePerUnitTotal]? = nil,
            credits: Clerk.BillingSubscriptionItem.NextInvoice.Totals.Credits? = nil,
            discounts: Clerk.BillingSubscriptionItem.NextInvoice.Totals.Discounts? = nil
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

extension Clerk.BillingSubscriptionItem.NextPayment.Totals.Credits {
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

extension Clerk.BillingSubscriptionItem.NextPayment.Totals.Credits {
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

extension Clerk.BillingSubscriptionItem.NextPayment.Totals.Discounts {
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

extension Clerk.BillingSubscriptionItem.NextPayment.Totals {
    @Coded(keys: .snake)
    public struct Credits: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.BillingSubscriptionItem.NextPayment.Totals.Credits.Proration?
        public var payer: Clerk.BillingSubscriptionItem.NextPayment.Totals.Credits.Payer?

        public init(
            total: Clerk.CommerceMoneyResponse,
            proration: Clerk.BillingSubscriptionItem.NextPayment.Totals.Credits.Proration? = nil,
            payer: Clerk.BillingSubscriptionItem.NextPayment.Totals.Credits.Payer? = nil
        ) {
            self.total = total
            self.proration = proration
            self.payer = payer
        }
    }
}

extension Clerk.BillingSubscriptionItem.NextPayment.Totals {
    @Coded(keys: .snake)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.BillingSubscriptionItem.NextPayment.Totals.Discounts.Proration?

        public init(total: Clerk.CommerceMoneyResponse, proration: Clerk.BillingSubscriptionItem.NextPayment.Totals.Discounts.Proration? = nil) {
            self.total = total
            self.proration = proration
        }
    }
}

extension Clerk.BillingSubscriptionItem.NextPayment {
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

extension Clerk.BillingSubscriptionItem.NextPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totals: Hashable, Sendable, JSON.Coded {
        public var subtotal: Clerk.CommerceMoneyResponse
        public var baseFee: Clerk.CommerceMoneyResponse
        public var taxTotal: Clerk.CommerceMoneyResponse
        public var grandTotal: Clerk.CommerceMoneyResponse
        public var perUnitTotals: [Clerk.CommercePerUnitTotal]?
        public var credits: Clerk.BillingSubscriptionItem.NextPayment.Totals.Credits?
        public var discounts: Clerk.BillingSubscriptionItem.NextPayment.Totals.Discounts?

        @inline(never)
        public init(
            subtotal: Clerk.CommerceMoneyResponse,
            baseFee: Clerk.CommerceMoneyResponse,
            taxTotal: Clerk.CommerceMoneyResponse,
            grandTotal: Clerk.CommerceMoneyResponse,
            perUnitTotals: [Clerk.CommercePerUnitTotal]? = nil,
            credits: Clerk.BillingSubscriptionItem.NextPayment.Totals.Credits? = nil,
            discounts: Clerk.BillingSubscriptionItem.NextPayment.Totals.Discounts? = nil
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

extension Clerk.BillingSubscriptionItem.Payer.Object {
    public var description: String { rawValue }
}

extension Clerk.BillingSubscriptionItem.Payer {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commercePayer = "commerce_payer"
    }
}

extension Clerk.BillingSubscriptionItem {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commerceSubscriptionItem = "commerce_subscription_item"
    }
}

extension Clerk.BillingSubscriptionItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case ended
        case pastDue
        case upcoming
        case incomplete
        case abandoned
        case other(String)
    }
}

extension Clerk.BillingSubscriptionItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credit: Hashable, Sendable, JSON.Coded {
        public var amount: Clerk.BillingSubscriptionItem.Credit.Amount?
        public var cycleRemainingPercent: Double?

        public init(amount: Clerk.BillingSubscriptionItem.Credit.Amount? = nil, cycleRemainingPercent: Double? = nil) {
            self.amount = amount
            self.cycleRemainingPercent = cycleRemainingPercent
        }
    }
}

extension Clerk.BillingSubscriptionItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Plan: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.BillingSubscriptionItem.Plan.Object
        public var id: String
        public var name: String
        public var amount: Int64
        public var amountFormatted: String
        public var annualMonthlyAmount: Int64
        public var annualMonthlyAmountFormatted: String
        public var annualAmount: Int64
        public var annualAmountFormatted: String
        public var currencySymbol: String
        public var currency: String
        public var description: String
        public var productId: String
        public var isDefault: Bool
        public var isRecurring: Bool
        public var publiclyVisible: Bool
        public var hasBaseFee: Bool
        public var payerType: [String]
        public var forPayerType: String
        public var slug: String
        public var avatarUrl: String
        public var features: [Clerk.BillingPlanFeature]
        public var fee: Clerk.BillingSubscriptionItem.Plan.Fee?
        public var annualMonthlyFee: Clerk.BillingSubscriptionItem.Plan.AnnualMonthlyFee?
        public var annualFee: Clerk.BillingSubscriptionItem.Plan.AnnualFee?
        public var period: String?
        public var interval: Int64?
        public var freeTrialEnabled: Bool?
        public var freeTrialDays: Int64?

        public init(
            id: String,
            name: String,
            amount: Int64,
            amountFormatted: String,
            annualMonthlyAmount: Int64,
            annualMonthlyAmountFormatted: String,
            annualAmount: Int64,
            annualAmountFormatted: String,
            currencySymbol: String,
            currency: String,
            description: String,
            productId: String,
            isDefault: Bool,
            isRecurring: Bool,
            publiclyVisible: Bool,
            hasBaseFee: Bool,
            payerType: [String],
            forPayerType: String,
            slug: String,
            avatarUrl: String,
            features: [Clerk.BillingPlanFeature],
            fee: Clerk.BillingSubscriptionItem.Plan.Fee? = nil,
            annualMonthlyFee: Clerk.BillingSubscriptionItem.Plan.AnnualMonthlyFee? = nil,
            annualFee: Clerk.BillingSubscriptionItem.Plan.AnnualFee? = nil,
            period: String? = nil,
            interval: Int64? = nil,
            freeTrialEnabled: Bool? = nil,
            freeTrialDays: Int64? = nil
        ) {
            self.id = id
            self.name = name
            self.amount = amount
            self.amountFormatted = amountFormatted
            self.annualMonthlyAmount = annualMonthlyAmount
            self.annualMonthlyAmountFormatted = annualMonthlyAmountFormatted
            self.annualAmount = annualAmount
            self.annualAmountFormatted = annualAmountFormatted
            self.currencySymbol = currencySymbol
            self.currency = currency
            self.description = description
            self.productId = productId
            self.isDefault = isDefault
            self.isRecurring = isRecurring
            self.publiclyVisible = publiclyVisible
            self.hasBaseFee = hasBaseFee
            self.payerType = payerType
            self.forPayerType = forPayerType
            self.slug = slug
            self.avatarUrl = avatarUrl
            self.features = features
            self.fee = fee
            self.annualMonthlyFee = annualMonthlyFee
            self.annualFee = annualFee
            self.period = period
            self.interval = interval
            self.freeTrialEnabled = freeTrialEnabled
            self.freeTrialDays = freeTrialDays
            self.object = .commercePlan
        }

        private init(
            object: Clerk.BillingSubscriptionItem.Plan.Object,
            id: String,
            name: String,
            amount: Int64,
            amountFormatted: String,
            annualMonthlyAmount: Int64,
            annualMonthlyAmountFormatted: String,
            annualAmount: Int64,
            annualAmountFormatted: String,
            currencySymbol: String,
            currency: String,
            description: String,
            productId: String,
            isDefault: Bool,
            isRecurring: Bool,
            publiclyVisible: Bool,
            hasBaseFee: Bool,
            payerType: [String],
            forPayerType: String,
            slug: String,
            avatarUrl: String,
            features: [Clerk.BillingPlanFeature],
            fee: Clerk.BillingSubscriptionItem.Plan.Fee?,
            annualMonthlyFee: Clerk.BillingSubscriptionItem.Plan.AnnualMonthlyFee?,
            annualFee: Clerk.BillingSubscriptionItem.Plan.AnnualFee?,
            period: String?,
            interval: Int64?,
            freeTrialEnabled: Bool?,
            freeTrialDays: Int64?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.amount = amount
            self.amountFormatted = amountFormatted
            self.annualMonthlyAmount = annualMonthlyAmount
            self.annualMonthlyAmountFormatted = annualMonthlyAmountFormatted
            self.annualAmount = annualAmount
            self.annualAmountFormatted = annualAmountFormatted
            self.currencySymbol = currencySymbol
            self.currency = currency
            self.description = description
            self.productId = productId
            self.isDefault = isDefault
            self.isRecurring = isRecurring
            self.publiclyVisible = publiclyVisible
            self.hasBaseFee = hasBaseFee
            self.payerType = payerType
            self.forPayerType = forPayerType
            self.slug = slug
            self.avatarUrl = avatarUrl
            self.features = features
            self.fee = fee
            self.annualMonthlyFee = annualMonthlyFee
            self.annualFee = annualFee
            self.period = period
            self.interval = interval
            self.freeTrialEnabled = freeTrialEnabled
            self.freeTrialDays = freeTrialDays
        }
    }
}

extension Clerk.BillingSubscriptionItem {
    public enum PlanPeriod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case month
        case annual
        case other(String)
    }
}

extension Clerk.BillingSubscriptionItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentSource: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.BillingSubscriptionItem.PaymentSource.Object
        public var id: String
        public var payerId: String
        public var paymentMethod: Clerk.BillingSubscriptionItem.PaymentSource.PaymentMethod
        public var gateway: String
        public var gatewayExternalId: String
        public var last4: String
        public var status: Clerk.BillingSubscriptionItem.PaymentSource.Status
        public var walletType: String
        public var cardType: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var isDefault: Bool?
        public var gatewayExternalAccountId: String?
        public var expiryYear: Int64?
        public var expiryMonth: Int64?
        public var isRemovable: Bool?

        public init(
            id: String,
            payerId: String,
            paymentMethod: Clerk.BillingSubscriptionItem.PaymentSource.PaymentMethod,
            gateway: String,
            gatewayExternalId: String,
            last4: String,
            status: Clerk.BillingSubscriptionItem.PaymentSource.Status,
            walletType: String,
            cardType: String,
            createdAt: Int64,
            updatedAt: Int64,
            isDefault: Bool? = nil,
            gatewayExternalAccountId: String? = nil,
            expiryYear: Int64? = nil,
            expiryMonth: Int64? = nil,
            isRemovable: Bool? = nil
        ) {
            self.id = id
            self.payerId = payerId
            self.paymentMethod = paymentMethod
            self.gateway = gateway
            self.gatewayExternalId = gatewayExternalId
            self.last4 = last4
            self.status = status
            self.walletType = walletType
            self.cardType = cardType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.isDefault = isDefault
            self.gatewayExternalAccountId = gatewayExternalAccountId
            self.expiryYear = expiryYear
            self.expiryMonth = expiryMonth
            self.isRemovable = isRemovable
            self.object = .commerceSource
        }

        private init(
            object: Clerk.BillingSubscriptionItem.PaymentSource.Object,
            id: String,
            payerId: String,
            paymentMethod: Clerk.BillingSubscriptionItem.PaymentSource.PaymentMethod,
            gateway: String,
            gatewayExternalId: String,
            last4: String,
            status: Clerk.BillingSubscriptionItem.PaymentSource.Status,
            walletType: String,
            cardType: String,
            createdAt: Int64,
            updatedAt: Int64,
            isDefault: Bool?,
            gatewayExternalAccountId: String?,
            expiryYear: Int64?,
            expiryMonth: Int64?,
            isRemovable: Bool?
        ) {
            self.object = object
            self.id = id
            self.payerId = payerId
            self.paymentMethod = paymentMethod
            self.gateway = gateway
            self.gatewayExternalId = gatewayExternalId
            self.last4 = last4
            self.status = status
            self.walletType = walletType
            self.cardType = cardType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.isDefault = isDefault
            self.gatewayExternalAccountId = gatewayExternalAccountId
            self.expiryYear = expiryYear
            self.expiryMonth = expiryMonth
            self.isRemovable = isRemovable
        }
    }
}

extension Clerk.BillingSubscriptionItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LifetimePaid: Hashable, Sendable, JSON.Coded {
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

extension Clerk.BillingSubscriptionItem {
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

extension Clerk.BillingSubscriptionItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextInvoice: Hashable, Sendable, JSON.Coded {
        public var amount: Clerk.BillingSubscriptionItem.NextInvoice.Amount?
        public var date: Int64?
        public var perUnitTotals: [Clerk.CommercePerUnitTotal]?
        public var totals: Clerk.BillingSubscriptionItem.NextInvoice.Totals?

        @inline(never)
        public init(
            amount: Clerk.BillingSubscriptionItem.NextInvoice.Amount? = nil,
            date: Int64? = nil,
            perUnitTotals: [Clerk.CommercePerUnitTotal]? = nil,
            totals: Clerk.BillingSubscriptionItem.NextInvoice.Totals? = nil
        ) {
            self.amount = amount
            self.date = date
            self.perUnitTotals = perUnitTotals
            self.totals = totals
        }
    }
}

extension Clerk.BillingSubscriptionItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NextPayment: Hashable, Sendable, JSON.Coded {
        public var amount: Clerk.BillingSubscriptionItem.NextPayment.Amount?
        public var date: Int64?
        public var perUnitTotals: [Clerk.CommercePerUnitTotal]?
        public var totals: Clerk.BillingSubscriptionItem.NextPayment.Totals?

        @inline(never)
        public init(
            amount: Clerk.BillingSubscriptionItem.NextPayment.Amount? = nil,
            date: Int64? = nil,
            perUnitTotals: [Clerk.CommercePerUnitTotal]? = nil,
            totals: Clerk.BillingSubscriptionItem.NextPayment.Totals? = nil
        ) {
            self.amount = amount
            self.date = date
            self.perUnitTotals = perUnitTotals
            self.totals = totals
        }
    }
}

extension Clerk.BillingSubscriptionItem {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Payer: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.BillingSubscriptionItem.Payer.Object
        public var id: String
        public var instanceId: String
        public var firstName: String
        public var lastName: String
        public var email: String
        public var imageUrl: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var userId: String?
        public var organizationId: String?
        public var organizationName: String?
        public var creditsBalance: Clerk.CommerceMoneyResponse?

        public init(
            id: String,
            instanceId: String,
            firstName: String,
            lastName: String,
            email: String,
            imageUrl: String,
            createdAt: Int64,
            updatedAt: Int64,
            userId: String? = nil,
            organizationId: String? = nil,
            organizationName: String? = nil,
            creditsBalance: Clerk.CommerceMoneyResponse? = nil
        ) {
            self.id = id
            self.instanceId = instanceId
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.imageUrl = imageUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.userId = userId
            self.organizationId = organizationId
            self.organizationName = organizationName
            self.creditsBalance = creditsBalance
            self.object = .commercePayer
        }

        private init(
            object: Clerk.BillingSubscriptionItem.Payer.Object,
            id: String,
            instanceId: String,
            firstName: String,
            lastName: String,
            email: String,
            imageUrl: String,
            createdAt: Int64,
            updatedAt: Int64,
            userId: String?,
            organizationId: String?,
            organizationName: String?,
            creditsBalance: Clerk.CommerceMoneyResponse?
        ) {
            self.object = object
            self.id = id
            self.instanceId = instanceId
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.imageUrl = imageUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.userId = userId
            self.organizationId = organizationId
            self.organizationName = organizationName
            self.creditsBalance = creditsBalance
        }
    }
}
