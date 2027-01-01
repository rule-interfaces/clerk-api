public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommerceSubscription: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.CommerceSubscription.Object
        public var id: String
        public var instanceId: String
        public var status: Clerk.CommerceSubscription.Status
        public var payerId: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var subscriptionItems: [Clerk.CommerceSubscriptionItem]
        public var activeAt: Int64?
        public var pastDueAt: Int64?
        public var nextPayment: Clerk.CommerceSubscriptionNextPayment?
        public var eligibleForFreeTrial: Bool?

        @inline(never)
        public init(
            id: String,
            instanceId: String,
            status: Clerk.CommerceSubscription.Status,
            payerId: String,
            createdAt: Int64,
            updatedAt: Int64,
            subscriptionItems: [Clerk.CommerceSubscriptionItem],
            activeAt: Int64? = nil,
            pastDueAt: Int64? = nil,
            nextPayment: Clerk.CommerceSubscriptionNextPayment? = nil,
            eligibleForFreeTrial: Bool? = nil
        ) {
            self.id = id
            self.instanceId = instanceId
            self.status = status
            self.payerId = payerId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.subscriptionItems = subscriptionItems
            self.activeAt = activeAt
            self.pastDueAt = pastDueAt
            self.nextPayment = nextPayment
            self.eligibleForFreeTrial = eligibleForFreeTrial
            self.object = .commerceSubscription
        }

        private init(
            object: Clerk.CommerceSubscription.Object,
            id: String,
            instanceId: String,
            status: Clerk.CommerceSubscription.Status,
            payerId: String,
            createdAt: Int64,
            updatedAt: Int64,
            subscriptionItems: [Clerk.CommerceSubscriptionItem],
            activeAt: Int64?,
            pastDueAt: Int64?,
            nextPayment: Clerk.CommerceSubscriptionNextPayment?,
            eligibleForFreeTrial: Bool?
        ) {
            self.object = object
            self.id = id
            self.instanceId = instanceId
            self.status = status
            self.payerId = payerId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.subscriptionItems = subscriptionItems
            self.activeAt = activeAt
            self.pastDueAt = pastDueAt
            self.nextPayment = nextPayment
            self.eligibleForFreeTrial = eligibleForFreeTrial
        }
    }
}

extension Clerk.CommerceSubscription.Object {
    public var description: String { rawValue }
}

extension Clerk.CommerceSubscription.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "past_due": .pastDue
            case "canceled": .canceled
            case "ended": .ended
            case "abandoned": .abandoned
            case "incomplete": .incomplete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pastDue: "past_due"
        case .canceled: "canceled"
        case .ended: "ended"
        case .abandoned: "abandoned"
        case .incomplete: "incomplete"
        case .other(let value): value
        }
    }
}

extension Clerk.CommerceSubscription {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case commerceSubscription = "commerce_subscription"
    }
}

extension Clerk.CommerceSubscription {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pastDue
        case canceled
        case ended
        case abandoned
        case incomplete
        case other(String)
    }
}
