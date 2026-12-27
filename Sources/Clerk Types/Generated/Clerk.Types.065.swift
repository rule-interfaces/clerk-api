public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedCommercePlanResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.CommercePlan]
        public var totalCount: Int64

        public init(data: [Clerk.CommercePlan], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
