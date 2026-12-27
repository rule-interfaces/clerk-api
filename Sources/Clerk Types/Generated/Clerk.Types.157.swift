public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPlan: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.BillingPlan.Object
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
        public var fee: Clerk.BillingPlan.Fee?
        public var annualMonthlyFee: Clerk.BillingPlan.AnnualMonthlyFee?
        public var annualFee: Clerk.BillingPlan.AnnualFee?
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
            fee: Clerk.BillingPlan.Fee? = nil,
            annualMonthlyFee: Clerk.BillingPlan.AnnualMonthlyFee? = nil,
            annualFee: Clerk.BillingPlan.AnnualFee? = nil,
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
            object: Clerk.BillingPlan.Object,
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
            fee: Clerk.BillingPlan.Fee?,
            annualMonthlyFee: Clerk.BillingPlan.AnnualMonthlyFee?,
            annualFee: Clerk.BillingPlan.AnnualFee?,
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

extension Clerk.BillingPlan.Object {
    public var description: String { rawValue }
}

extension Clerk.BillingPlan {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commercePlan = "commerce_plan"
    }
}

extension Clerk.BillingPlan {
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

extension Clerk.BillingPlan {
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

extension Clerk.BillingPlan {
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
