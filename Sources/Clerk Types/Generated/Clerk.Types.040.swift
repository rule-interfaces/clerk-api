public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationInvitations: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.OrganizationInvitation]
        public var totalCount: Int64

        public init(data: [Clerk.OrganizationInvitation], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
