public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SubscriptionPerUnitTotalTier: Hashable, Sendable, JSON.Coded {
        public var feePerBlock: Clerk.CommerceMoneyResponse
        public var total: Clerk.CommerceMoneyResponse
        public var quantity: Int64?

        public init(feePerBlock: Clerk.CommerceMoneyResponse, total: Clerk.CommerceMoneyResponse, quantity: Int64? = nil) {
            self.feePerBlock = feePerBlock
            self.total = total
            self.quantity = quantity
        }
    }
}
