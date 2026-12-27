public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.Permission]
        public var totalCount: Int64

        public init(data: [Clerk.Permission], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
