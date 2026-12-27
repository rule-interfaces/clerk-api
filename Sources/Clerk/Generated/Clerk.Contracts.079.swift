public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct ScimDirectories: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var scimDirectories: Clerk.Path.ScimDirectories { .init(contract: contract) }
}

extension Clerk.Path.ScimDirectories {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> ClerkContracts2.ScimDirectories.Reply.List {
        try await self.contract.scimDirectories.list(ClerkContracts2.ScimDirectories.Request.ListQuery(limit: limit, offset: offset))
    }

    public func create(
        enterpriseConnectionId: String,
        provider: String,
        name: String? = nil,
        groupRoleMappings: [ClerkContracts2.ScimDirectories.Request.Create.GroupRoleMappings]? = nil
    ) async throws(Clerk.Failure) -> Clerk.SCIMDirectory {
        try await self.contract.scimDirectories.create(
            ClerkContracts2.ScimDirectories.Request.Create(enterpriseConnectionId: enterpriseConnectionId, provider: provider, name: name, groupRoleMappings: groupRoleMappings)
        )
    }
}
