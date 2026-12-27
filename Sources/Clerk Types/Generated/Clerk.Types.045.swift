public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organizations: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.Organization]
        public var totalCount: Int64

        public init(data: [Clerk.Organization], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationsWithoutTotalCount: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.Organization]

        public init(data: [Clerk.Organization]) {
            self.data = data
        }
    }
}
