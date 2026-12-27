public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommerceCreditBalanceResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var balance: Clerk.CommerceCreditBalanceResponse.Balance?

        public init(object: String, balance: Clerk.CommerceCreditBalanceResponse.Balance? = nil) {
            self.object = object
            self.balance = balance
        }
    }
}

extension Clerk.CommerceCreditBalanceResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Balance: Hashable, Sendable, JSON.Coded {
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
