public import Clerk_Contracts_1
public import Clerk_Types
public import JSON

extension Clerk.Path {
    public struct Organizations: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var organizations: Clerk.Path.Organizations { .init(contract: contract) }
}

extension Clerk.Path.Organizations {
    public func list(
        includeMembersCount: Bool? = nil,
        includeMissingMemberWithElevatedPermissions: Bool? = nil,
        query: String? = nil,
        userId: [String]? = nil,
        organizationId: [String]? = nil,
        orderBy: String? = nil,
        metadata: [String]? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        pagination: ClerkContracts1.Organizations.Request.ListQuery.Pagination? = nil,
        startingAfter: String? = nil
    ) async throws(Clerk.Failure) -> ClerkContracts1.Organizations.Reply.List {
        try await self.contract.organizations.list(
            ClerkContracts1.Organizations.Request.ListQuery(
                includeMembersCount: includeMembersCount,
                includeMissingMemberWithElevatedPermissions: includeMissingMemberWithElevatedPermissions,
                query: query,
                userId: userId,
                organizationId: organizationId,
                orderBy: orderBy,
                metadata: metadata,
                limit: limit,
                offset: offset,
                pagination: pagination,
                startingAfter: startingAfter
            )
        )
    }

    public func create(
        name: String,
        createdBy: String? = nil,
        privateMetadata: JSON? = nil,
        publicMetadata: JSON? = nil,
        slug: String? = nil,
        maxAllowedMemberships: Int64? = nil,
        createdAt: String? = nil,
        roleSetKey: String? = nil
    ) async throws(Clerk.Failure) -> Clerk.Organization {
        try await self.contract.organizations.create(
            ClerkContracts1.Organizations.Request.Create(
                name: name,
                createdBy: createdBy,
                privateMetadata: privateMetadata,
                publicMetadata: publicMetadata,
                slug: slug,
                maxAllowedMemberships: maxAllowedMemberships,
                createdAt: createdAt,
                roleSetKey: roleSetKey
            )
        )
    }
}
