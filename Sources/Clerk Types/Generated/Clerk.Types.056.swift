public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLConnections: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.SAMLConnection]
        public var totalCount: Int64

        public init(data: [Clerk.SAMLConnection], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
