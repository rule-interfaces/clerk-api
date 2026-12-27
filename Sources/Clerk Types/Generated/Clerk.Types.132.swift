public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommerceSubscriptionCreditResponse: Hashable, Sendable, JSON.Coded {
        public var amount: Clerk.CommerceSubscriptionCreditResponse.Amount?
        public var cycleRemainingPercent: Double?

        public init(amount: Clerk.CommerceSubscriptionCreditResponse.Amount? = nil, cycleRemainingPercent: Double? = nil) {
            self.amount = amount
            self.cycleRemainingPercent = cycleRemainingPercent
        }
    }
}

extension Clerk.CommerceSubscriptionCreditResponse {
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
