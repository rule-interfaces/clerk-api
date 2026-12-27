public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommercePlanUnitPriceTier: Hashable, Sendable, JSON.Coded {
        public var startsAtBlock: Int64
        public var feePerBlock: Clerk.CommerceMoneyResponse
        public var endsAfterBlock: Int64?

        public init(startsAtBlock: Int64, feePerBlock: Clerk.CommerceMoneyResponse, endsAfterBlock: Int64? = nil) {
            self.startsAtBlock = startsAtBlock
            self.feePerBlock = feePerBlock
            self.endsAfterBlock = endsAfterBlock
        }
    }
}
