public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedBillingPriceResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.BillingPriceResponse]
        public var totalCount: Int64

        public init(data: [Clerk.BillingPriceResponse], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
