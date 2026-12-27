public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDomains: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.OrganizationDomain]
        public var totalCount: Int64

        public init(data: [Clerk.OrganizationDomain], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
