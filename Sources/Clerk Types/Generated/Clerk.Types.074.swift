public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedBillingStatementResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.BillingStatement]
        public var totalCount: Int64

        public init(data: [Clerk.BillingStatement], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
