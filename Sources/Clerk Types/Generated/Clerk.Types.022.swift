public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlocklistIdentifiers: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.BlocklistIdentifier]
        public var totalCount: Int64

        public init(data: [Clerk.BlocklistIdentifier], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
