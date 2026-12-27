public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseConnectionTestRunResponse: Hashable, Sendable, JSON.Coded {
        public var url: String

        public init(url: String) {
            self.url = url
        }
    }
}

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseConnections: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.EnterpriseConnection]
        public var totalCount: Int64

        public init(data: [Clerk.EnterpriseConnection], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
