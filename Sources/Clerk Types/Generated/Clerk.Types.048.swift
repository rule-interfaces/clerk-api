public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Roles: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.Role]
        public var totalCount: Int64

        public init(data: [Clerk.Role], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
