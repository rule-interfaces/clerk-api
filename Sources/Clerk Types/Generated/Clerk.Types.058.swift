public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseConnectionTestRuns: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.EnterpriseConnectionTestRun]
        public var totalCount: Int64

        public init(data: [Clerk.EnterpriseConnectionTestRun], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
