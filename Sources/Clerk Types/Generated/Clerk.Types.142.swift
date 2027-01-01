public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPaymentAttempt: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.BillingPaymentAttempt.Object
        public var id: String
        public var paymentId: String
        public var instanceId: String
        public var chargeType: String
        public var payeeId: String
        public var payee: JSON
        public var payerId: String
        public var payer: Clerk.CommercePayerResponse
        public var amount: Clerk.CommerceMoneyResponse
        public var paymentMethodId: String
        public var paymentMethod: Clerk.CommercePaymentMethodResponse
        public var statementId: String
        public var status: Clerk.BillingPaymentAttempt.Status
        public var createdAt: Int64
        public var updatedAt: Int64
        public var subscriptionItemId: String?
        public var subscriptionItem: JSON?
        public var totals: Clerk.BillingPaymentAttempt.Totals?
        public var gatewayExternalId: String?
        public var gatewayExternalUrl: String?
        public var paidAt: Int64?
        public var failedAt: Int64?

        @inline(never)
        public init(
            id: String,
            paymentId: String,
            instanceId: String,
            chargeType: String,
            payeeId: String,
            payee: JSON,
            payerId: String,
            payer: Clerk.CommercePayerResponse,
            amount: Clerk.CommerceMoneyResponse,
            paymentMethodId: String,
            paymentMethod: Clerk.CommercePaymentMethodResponse,
            statementId: String,
            status: Clerk.BillingPaymentAttempt.Status,
            createdAt: Int64,
            updatedAt: Int64,
            subscriptionItemId: String? = nil,
            subscriptionItem: JSON? = nil,
            totals: Clerk.BillingPaymentAttempt.Totals? = nil,
            gatewayExternalId: String? = nil,
            gatewayExternalUrl: String? = nil,
            paidAt: Int64? = nil,
            failedAt: Int64? = nil
        ) {
            self.id = id
            self.paymentId = paymentId
            self.instanceId = instanceId
            self.chargeType = chargeType
            self.payeeId = payeeId
            self.payee = payee
            self.payerId = payerId
            self.payer = payer
            self.amount = amount
            self.paymentMethodId = paymentMethodId
            self.paymentMethod = paymentMethod
            self.statementId = statementId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.subscriptionItemId = subscriptionItemId
            self.subscriptionItem = subscriptionItem
            self.totals = totals
            self.gatewayExternalId = gatewayExternalId
            self.gatewayExternalUrl = gatewayExternalUrl
            self.paidAt = paidAt
            self.failedAt = failedAt
            self.object = .commercePayment
        }

        private init(
            object: Clerk.BillingPaymentAttempt.Object,
            id: String,
            paymentId: String,
            instanceId: String,
            chargeType: String,
            payeeId: String,
            payee: JSON,
            payerId: String,
            payer: Clerk.CommercePayerResponse,
            amount: Clerk.CommerceMoneyResponse,
            paymentMethodId: String,
            paymentMethod: Clerk.CommercePaymentMethodResponse,
            statementId: String,
            status: Clerk.BillingPaymentAttempt.Status,
            createdAt: Int64,
            updatedAt: Int64,
            subscriptionItemId: String?,
            subscriptionItem: JSON?,
            totals: Clerk.BillingPaymentAttempt.Totals?,
            gatewayExternalId: String?,
            gatewayExternalUrl: String?,
            paidAt: Int64?,
            failedAt: Int64?
        ) {
            self.object = object
            self.id = id
            self.paymentId = paymentId
            self.instanceId = instanceId
            self.chargeType = chargeType
            self.payeeId = payeeId
            self.payee = payee
            self.payerId = payerId
            self.payer = payer
            self.amount = amount
            self.paymentMethodId = paymentMethodId
            self.paymentMethod = paymentMethod
            self.statementId = statementId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.subscriptionItemId = subscriptionItemId
            self.subscriptionItem = subscriptionItem
            self.totals = totals
            self.gatewayExternalId = gatewayExternalId
            self.gatewayExternalUrl = gatewayExternalUrl
            self.paidAt = paidAt
            self.failedAt = failedAt
        }
    }
}

extension Clerk.BillingPaymentAttempt.Object {
    public var description: String { rawValue }
}

extension Clerk.BillingPaymentAttempt.Totals.Credits {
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

extension Clerk.BillingPaymentAttempt.Totals.Credits {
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

extension Clerk.BillingPaymentAttempt.Totals.Discounts {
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

extension Clerk.BillingPaymentAttempt.Totals {
    @Coded(keys: .snake)
    public struct Credits: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.BillingPaymentAttempt.Totals.Credits.Proration?
        public var payer: Clerk.BillingPaymentAttempt.Totals.Credits.Payer?

        public init(total: Clerk.CommerceMoneyResponse, proration: Clerk.BillingPaymentAttempt.Totals.Credits.Proration? = nil, payer: Clerk.BillingPaymentAttempt.Totals.Credits.Payer? = nil) {
            self.total = total
            self.proration = proration
            self.payer = payer
        }
    }
}

extension Clerk.BillingPaymentAttempt.Totals {
    @Coded(keys: .snake)
    public struct Discounts: Hashable, Sendable, JSON.Coded {
        public var total: Clerk.CommerceMoneyResponse
        public var proration: Clerk.BillingPaymentAttempt.Totals.Discounts.Proration?

        public init(total: Clerk.CommerceMoneyResponse, proration: Clerk.BillingPaymentAttempt.Totals.Discounts.Proration? = nil) {
            self.total = total
            self.proration = proration
        }
    }
}

extension Clerk.BillingPaymentAttempt.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "paid": .paid
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .paid: "paid"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Clerk.BillingPaymentAttempt {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commercePayment = "commerce_payment"
    }
}

extension Clerk.BillingPaymentAttempt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totals: Hashable, Sendable, JSON.Coded {
        public var subtotal: Clerk.CommerceMoneyResponse
        public var baseFee: Clerk.CommerceMoneyResponse
        public var taxTotal: Clerk.CommerceMoneyResponse
        public var grandTotal: Clerk.CommerceMoneyResponse
        public var perUnitTotals: [Clerk.SubscriptionPerUnitTotal]?
        public var credits: Clerk.BillingPaymentAttempt.Totals.Credits?
        public var discounts: Clerk.BillingPaymentAttempt.Totals.Discounts?

        @inline(never)
        public init(
            subtotal: Clerk.CommerceMoneyResponse,
            baseFee: Clerk.CommerceMoneyResponse,
            taxTotal: Clerk.CommerceMoneyResponse,
            grandTotal: Clerk.CommerceMoneyResponse,
            perUnitTotals: [Clerk.SubscriptionPerUnitTotal]? = nil,
            credits: Clerk.BillingPaymentAttempt.Totals.Credits? = nil,
            discounts: Clerk.BillingPaymentAttempt.Totals.Discounts? = nil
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

extension Clerk.BillingPaymentAttempt {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case paid
        case failed
        case other(String)
    }
}
