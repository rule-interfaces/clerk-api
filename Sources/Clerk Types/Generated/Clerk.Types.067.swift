public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPriceResponse: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.BillingPriceResponse.Object
        public var id: String
        public var planId: String
        public var instanceId: String
        public var currency: String
        public var currencySymbol: String
        public var amount: Int64
        public var annualMonthlyAmount: Int64
        public var isDefault: Bool
        public var createdAt: Int64
        public var supportedBillingPeriods: Clerk.BillingPriceResponse.SupportedBillingPeriods
        public var fee: Clerk.BillingPriceResponse.Fee?
        public var annualMonthlyFee: Clerk.BillingPriceResponse.AnnualMonthlyFee?
        public var description: String?

        public init(
            id: String,
            planId: String,
            instanceId: String,
            currency: String,
            currencySymbol: String,
            amount: Int64,
            annualMonthlyAmount: Int64,
            isDefault: Bool,
            createdAt: Int64,
            supportedBillingPeriods: Clerk.BillingPriceResponse.SupportedBillingPeriods,
            fee: Clerk.BillingPriceResponse.Fee? = nil,
            annualMonthlyFee: Clerk.BillingPriceResponse.AnnualMonthlyFee? = nil,
            description: String? = nil
        ) {
            self.id = id
            self.planId = planId
            self.instanceId = instanceId
            self.currency = currency
            self.currencySymbol = currencySymbol
            self.amount = amount
            self.annualMonthlyAmount = annualMonthlyAmount
            self.isDefault = isDefault
            self.createdAt = createdAt
            self.supportedBillingPeriods = supportedBillingPeriods
            self.fee = fee
            self.annualMonthlyFee = annualMonthlyFee
            self.description = description
            self.object = .commercePrice
        }

        private init(
            object: Clerk.BillingPriceResponse.Object,
            id: String,
            planId: String,
            instanceId: String,
            currency: String,
            currencySymbol: String,
            amount: Int64,
            annualMonthlyAmount: Int64,
            isDefault: Bool,
            createdAt: Int64,
            supportedBillingPeriods: Clerk.BillingPriceResponse.SupportedBillingPeriods,
            fee: Clerk.BillingPriceResponse.Fee?,
            annualMonthlyFee: Clerk.BillingPriceResponse.AnnualMonthlyFee?,
            description: String?
        ) {
            self.object = object
            self.id = id
            self.planId = planId
            self.instanceId = instanceId
            self.currency = currency
            self.currencySymbol = currencySymbol
            self.amount = amount
            self.annualMonthlyAmount = annualMonthlyAmount
            self.isDefault = isDefault
            self.createdAt = createdAt
            self.supportedBillingPeriods = supportedBillingPeriods
            self.fee = fee
            self.annualMonthlyFee = annualMonthlyFee
            self.description = description
        }
    }
}

extension Clerk.BillingPriceResponse.Object {
    public var description: String { rawValue }
}

extension Clerk.BillingPriceResponse.SupportedBillingPeriods {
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

extension Clerk.BillingPriceResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commercePrice = "commerce_price"
    }
}

extension Clerk.BillingPriceResponse {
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

extension Clerk.BillingPriceResponse {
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

extension Clerk.BillingPriceResponse {
    public enum SupportedBillingPeriods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case month
        case annual
        case both
        case other(String)
    }
}
