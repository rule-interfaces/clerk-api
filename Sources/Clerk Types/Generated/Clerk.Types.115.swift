public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommerceSubscriptionNextPayment: Hashable, Sendable, JSON.Coded {
        public var date: Int64
        public var amount: Clerk.CommerceMoneyResponse
        public var perUnitTotals: [Clerk.SubscriptionPerUnitTotal]?
        public var totals: Clerk.CommerceSubscriptionNextPayment.Totals?

        @inline(never)
        public init(date: Int64, amount: Clerk.CommerceMoneyResponse, perUnitTotals: [Clerk.SubscriptionPerUnitTotal]? = nil, totals: Clerk.CommerceSubscriptionNextPayment.Totals? = nil) {
            self.date = date
            self.amount = amount
            self.perUnitTotals = perUnitTotals
            self.totals = totals
        }
    }
}

extension Clerk.CommerceSubscriptionNextPayment.Totals.Credits {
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

extension Clerk.CommerceSubscriptionNextPayment.Totals.Credits {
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

extension Clerk.CommerceSubscriptionNextPayment.Totals.Discounts {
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

extension Clerk.CommerceSubscriptionNextPayment.Totals {
    @Coded(keys: .snake)
    public struct Credits: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.CommerceSubscriptionNextPayment.Totals.Credits.Proration?
        public var payer: Clerk.CommerceSubscriptionNextPayment.Totals.Credits.Payer?

        public init(
            total: Clerk.CommerceMoneyResponse,
            proration: Clerk.CommerceSubscriptionNextPayment.Totals.Credits.Proration? = nil,
            payer: Clerk.CommerceSubscriptionNextPayment.Totals.Credits.Payer? = nil
        ) {
            self.total = total
            self.proration = proration
            self.payer = payer
        }
    }
}

extension Clerk.CommerceSubscriptionNextPayment.Totals {
    @Coded(keys: .snake)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.CommerceSubscriptionNextPayment.Totals.Discounts.Proration?

        public init(total: Clerk.CommerceMoneyResponse, proration: Clerk.CommerceSubscriptionNextPayment.Totals.Discounts.Proration? = nil) {
            self.total = total
            self.proration = proration
        }
    }
}

extension Clerk.CommerceSubscriptionNextPayment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totals: Hashable, Sendable, JSON.Coded {
        public var subtotal: Clerk.CommerceMoneyResponse
        public var baseFee: Clerk.CommerceMoneyResponse
        public var taxTotal: Clerk.CommerceMoneyResponse
        public var grandTotal: Clerk.CommerceMoneyResponse
        public var perUnitTotals: [Clerk.SubscriptionPerUnitTotal]?
        public var credits: Clerk.CommerceSubscriptionNextPayment.Totals.Credits?
        public var discounts: Clerk.CommerceSubscriptionNextPayment.Totals.Discounts?

        @inline(never)
        public init(
            subtotal: Clerk.CommerceMoneyResponse,
            baseFee: Clerk.CommerceMoneyResponse,
            taxTotal: Clerk.CommerceMoneyResponse,
            grandTotal: Clerk.CommerceMoneyResponse,
            perUnitTotals: [Clerk.SubscriptionPerUnitTotal]? = nil,
            credits: Clerk.CommerceSubscriptionNextPayment.Totals.Credits? = nil,
            discounts: Clerk.CommerceSubscriptionNextPayment.Totals.Discounts? = nil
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
