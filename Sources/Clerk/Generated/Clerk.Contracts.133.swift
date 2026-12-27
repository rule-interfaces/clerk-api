import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct Organization: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
    }
}

extension Clerk.Path {
    public func organization(_ organizationId: String) -> Clerk.Path.Organization { .init(contract: contract, organizationId: organizationId) }
}

extension Clerk.Path.Organization {
    public func get(includeMembersCount: Bool? = nil, includeMissingMemberWithElevatedPermissions: Bool? = nil) async throws(Clerk.Failure) -> Clerk.Organization {
        try await self.contract.organizations.get(
            organizationId: self.organizationId,
            ClerkContracts1.Organizations.Request.GetQuery(includeMembersCount: includeMembersCount, includeMissingMemberWithElevatedPermissions: includeMissingMemberWithElevatedPermissions)
        )
    }

    public func update(
        name: String? = nil,
        slug: String? = nil,
        maxAllowedMemberships: Int64? = nil,
        adminDeleteEnabled: Bool? = nil,
        selfServeSsoEnabled: Bool? = nil,
        selfServeDirectorySyncEnabled: Bool? = nil,
        createdAt: String? = nil,
        roleSetKey: String? = nil,
        reassignmentMappings: [String: String]? = nil
    ) async throws(Clerk.Failure) -> Clerk.Organization {
        try await self.contract.organizations.update(
            organizationId: self.organizationId,
            ClerkContracts1.Organizations.Request.Update(
                name: name,
                slug: slug,
                maxAllowedMemberships: maxAllowedMemberships,
                adminDeleteEnabled: adminDeleteEnabled,
                selfServeSsoEnabled: selfServeSsoEnabled,
                selfServeDirectorySyncEnabled: selfServeDirectorySyncEnabled,
                createdAt: createdAt,
                roleSetKey: roleSetKey,
                reassignmentMappings: reassignmentMappings
            )
        )
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.organizations.delete(organizationId: self.organizationId) }
}
