public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPerUnitTotal: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var blockSize: Int64
        public var tiers: [Clerk.SubscriptionPerUnitTotalTier]

        public init(name: String, blockSize: Int64, tiers: [Clerk.SubscriptionPerUnitTotalTier]) {
            self.name = name
            self.blockSize = blockSize
            self.tiers = tiers
        }
    }
}
