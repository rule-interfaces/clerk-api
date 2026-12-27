public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct Directories: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var directories: Clerk.Path.Directories { .init(contract: contract) }
}

extension Clerk.Path.Directories {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> ClerkContracts2.Directories.Reply.List {
        try await self.contract.directories.list(ClerkContracts2.Directories.Request.ListQuery(limit: limit, offset: offset))
    }

    public func create(
        provider: String,
        enterpriseConnectionId: String? = nil,
        name: String? = nil,
        groupRoleMappings: [ClerkContracts2.Directories.Request.Create.GroupRoleMappings]? = nil
    ) async throws(Clerk.Failure) -> Clerk.Directory {
        try await self.contract.directories.create(
            ClerkContracts2.Directories.Request.Create(provider: provider, enterpriseConnectionId: enterpriseConnectionId, name: name, groupRoleMappings: groupRoleMappings)
        )
    }
}
