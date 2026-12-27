public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OAuthApplications: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.OAuthApplication]
        public var totalCount: Int64

        public init(data: [Clerk.OAuthApplication], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
