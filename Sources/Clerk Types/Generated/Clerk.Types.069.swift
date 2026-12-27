public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaginatedCommerceSubscriptionItemResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.CommerceSubscriptionItem]
        public var totalCount: Int64

        public init(data: [Clerk.CommerceSubscriptionItem], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
