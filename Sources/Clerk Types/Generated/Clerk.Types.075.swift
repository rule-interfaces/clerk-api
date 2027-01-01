public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingStatement: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.BillingStatement.Object
        public var id: String
        public var instanceId: String
        public var timestamp: Int64
        public var payer: Clerk.CommercePayerResponse
        public var status: Clerk.BillingStatement.Status
        public var totals: Clerk.BillingStatement.Totals
        public var groups: [Clerk.BillingStatement.Groups]

        @inline(never)
        public init(
            id: String,
            instanceId: String,
            timestamp: Int64,
            payer: Clerk.CommercePayerResponse,
            status: Clerk.BillingStatement.Status,
            totals: Clerk.BillingStatement.Totals,
            groups: [Clerk.BillingStatement.Groups]
        ) {
            self.id = id
            self.instanceId = instanceId
            self.timestamp = timestamp
            self.payer = payer
            self.status = status
            self.totals = totals
            self.groups = groups
            self.object = .commerceStatement
        }

        private init(
            object: Clerk.BillingStatement.Object,
            id: String,
            instanceId: String,
            timestamp: Int64,
            payer: Clerk.CommercePayerResponse,
            status: Clerk.BillingStatement.Status,
            totals: Clerk.BillingStatement.Totals,
            groups: [Clerk.BillingStatement.Groups]
        ) {
            self.object = object
            self.id = id
            self.instanceId = instanceId
            self.timestamp = timestamp
            self.payer = payer
            self.status = status
            self.totals = totals
            self.groups = groups
        }
    }
}

extension Clerk.BillingStatement.Object {
    public var description: String { rawValue }
}

extension Clerk.BillingStatement.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "closed": .closed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .closed: "closed"
        case .other(let value): value
        }
    }
}

extension Clerk.BillingStatement.Groups.Object {
    public var description: String { rawValue }
}

extension Clerk.BillingStatement.Groups {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commerceStatementGroup = "commerce_statement_group"
    }
}

extension Clerk.BillingStatement {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commerceStatement = "commerce_statement"
    }
}

extension Clerk.BillingStatement {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case closed
        case other(String)
    }
}

extension Clerk.BillingStatement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totals: Hashable, Sendable, JSON.Coded {
        public var grandTotal: Clerk.CommerceMoneyResponse
        public var subtotal: Clerk.CommerceMoneyResponse
        public var baseFee: Clerk.CommerceMoneyResponse
        public var taxTotal: Clerk.CommerceMoneyResponse

        public init(grandTotal: Clerk.CommerceMoneyResponse, subtotal: Clerk.CommerceMoneyResponse, baseFee: Clerk.CommerceMoneyResponse, taxTotal: Clerk.CommerceMoneyResponse) {
            self.grandTotal = grandTotal
            self.subtotal = subtotal
            self.baseFee = baseFee
            self.taxTotal = taxTotal
        }
    }
}

extension Clerk.BillingStatement {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Groups: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.BillingStatement.Groups.Object
        public var timestamp: Int64
        public var items: [Clerk.BillingPaymentAttempt]

        public init(timestamp: Int64, items: [Clerk.BillingPaymentAttempt]) {
            self.timestamp = timestamp
            self.items = items
            self.object = .commerceStatementGroup
        }

        private init(object: Clerk.BillingStatement.Groups.Object, timestamp: Int64, items: [Clerk.BillingPaymentAttempt]) {
            self.object = object
            self.timestamp = timestamp
            self.items = items
        }
    }
}
