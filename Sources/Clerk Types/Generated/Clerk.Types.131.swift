public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommercePlan: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.CommercePlan.Object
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
        public var fee: Clerk.CommercePlan.Fee?
        public var annualMonthlyFee: Clerk.CommercePlan.AnnualMonthlyFee?
        public var annualFee: Clerk.CommercePlan.AnnualFee?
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
            fee: Clerk.CommercePlan.Fee? = nil,
            annualMonthlyFee: Clerk.CommercePlan.AnnualMonthlyFee? = nil,
            annualFee: Clerk.CommercePlan.AnnualFee? = nil,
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
            object: Clerk.CommercePlan.Object,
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
            fee: Clerk.CommercePlan.Fee?,
            annualMonthlyFee: Clerk.CommercePlan.AnnualMonthlyFee?,
            annualFee: Clerk.CommercePlan.AnnualFee?,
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

extension Clerk.CommercePlan.Object {
    public var description: String { rawValue }
}

extension Clerk.CommercePlan {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commercePlan = "commerce_plan"
    }
}

extension Clerk.CommercePlan {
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

extension Clerk.CommercePlan {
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

extension Clerk.CommercePlan {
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
