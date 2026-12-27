public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationMemberships: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.OrganizationMembership]
        public var totalCount: Int64

        public init(data: [Clerk.OrganizationMembership], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationInvitationsWithPublicOrganizationData: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.OrganizationInvitationWithPublicOrganizationData]
        public var totalCount: Int64

        public init(data: [Clerk.OrganizationInvitationWithPublicOrganizationData], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
