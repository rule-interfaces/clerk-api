public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommerceDiscountRedemptionResponse: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.CommerceDiscountRedemptionResponse.Object
        public var id: String
        public var subscriptionItemId: String
        public var discountId: String
        public var source: Clerk.CommerceDiscountRedemptionResponse.Source
        public var cyclesApplied: Int32
        public var redeemedAt: Int64
        public var name: String?
        public var promoCode: String?
        public var effect: Clerk.CommerceDiscountRedemptionResponse.Effect?
        public var percentOff: Double?
        public var amountOff: Clerk.CommerceDiscountRedemptionResponse.AmountOff?
        public var amount: Clerk.CommerceDiscountRedemptionResponse.Amount?
        public var cyclesRemaining: Int32?
        public var status: Clerk.CommerceDiscountRedemptionResponse.Status?
        public var redeemedBy: String?

        public init(
            id: String,
            subscriptionItemId: String,
            discountId: String,
            source: Clerk.CommerceDiscountRedemptionResponse.Source,
            cyclesApplied: Int32,
            redeemedAt: Int64,
            name: String? = nil,
            promoCode: String? = nil,
            effect: Clerk.CommerceDiscountRedemptionResponse.Effect? = nil,
            percentOff: Double? = nil,
            amountOff: Clerk.CommerceDiscountRedemptionResponse.AmountOff? = nil,
            amount: Clerk.CommerceDiscountRedemptionResponse.Amount? = nil,
            cyclesRemaining: Int32? = nil,
            status: Clerk.CommerceDiscountRedemptionResponse.Status? = nil,
            redeemedBy: String? = nil
        ) {
            self.id = id
            self.subscriptionItemId = subscriptionItemId
            self.discountId = discountId
            self.source = source
            self.cyclesApplied = cyclesApplied
            self.redeemedAt = redeemedAt
            self.name = name
            self.promoCode = promoCode
            self.effect = effect
            self.percentOff = percentOff
            self.amountOff = amountOff
            self.amount = amount
            self.cyclesRemaining = cyclesRemaining
            self.status = status
            self.redeemedBy = redeemedBy
            self.object = .commerceDiscountRedemption
        }

        private init(
            object: Clerk.CommerceDiscountRedemptionResponse.Object,
            id: String,
            subscriptionItemId: String,
            discountId: String,
            source: Clerk.CommerceDiscountRedemptionResponse.Source,
            cyclesApplied: Int32,
            redeemedAt: Int64,
            name: String?,
            promoCode: String?,
            effect: Clerk.CommerceDiscountRedemptionResponse.Effect?,
            percentOff: Double?,
            amountOff: Clerk.CommerceDiscountRedemptionResponse.AmountOff?,
            amount: Clerk.CommerceDiscountRedemptionResponse.Amount?,
            cyclesRemaining: Int32?,
            status: Clerk.CommerceDiscountRedemptionResponse.Status?,
            redeemedBy: String?
        ) {
            self.object = object
            self.id = id
            self.subscriptionItemId = subscriptionItemId
            self.discountId = discountId
            self.source = source
            self.cyclesApplied = cyclesApplied
            self.redeemedAt = redeemedAt
            self.name = name
            self.promoCode = promoCode
            self.effect = effect
            self.percentOff = percentOff
            self.amountOff = amountOff
            self.amount = amount
            self.cyclesRemaining = cyclesRemaining
            self.status = status
            self.redeemedBy = redeemedBy
        }
    }
}

extension Clerk.CommerceDiscountRedemptionResponse.Object {
    public var description: String { rawValue }
}

extension Clerk.CommerceDiscountRedemptionResponse.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "promotion": .promotion
            case "manual": .manual
            case "promo_code": .promoCode
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .promotion: "promotion"
        case .manual: "manual"
        case .promoCode: "promo_code"
        case .other(let value): value
        }
    }
}

extension Clerk.CommerceDiscountRedemptionResponse.Effect {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "percentage": .percentage
            case "fixed_amount": .fixedAmount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percentage: "percentage"
        case .fixedAmount: "fixed_amount"
        case .other(let value): value
        }
    }
}

extension Clerk.CommerceDiscountRedemptionResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "exhausted": .exhausted
            case "removed": .removed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .exhausted: "exhausted"
        case .removed: "removed"
        case .other(let value): value
        }
    }
}

extension Clerk.CommerceDiscountRedemptionResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commerceDiscountRedemption = "commerce_discount_redemption"
    }
}

extension Clerk.CommerceDiscountRedemptionResponse {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case promotion
        case manual
        case promoCode
        case other(String)
    }
}

extension Clerk.CommerceDiscountRedemptionResponse {
    public enum Effect: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percentage
        case fixedAmount
        case other(String)
    }
}

extension Clerk.CommerceDiscountRedemptionResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AmountOff: Hashable, Sendable, JSON.Coded {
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

extension Clerk.CommerceDiscountRedemptionResponse {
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

extension Clerk.CommerceDiscountRedemptionResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case exhausted
        case removed
        case other(String)
    }
}
