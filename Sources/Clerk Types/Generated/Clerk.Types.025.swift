public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.Domain]
        public var totalCount: Int64

        public init(data: [Clerk.Domain], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
