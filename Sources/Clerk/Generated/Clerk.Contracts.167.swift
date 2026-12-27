public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.ScimDirectory {
    public struct GroupRoleMappings: Sendable {
        package let contract: ClerkContracts.API
        package let scimDirectoryId: String
    }
}

extension Clerk.Path.ScimDirectory {
    public var groupRoleMappings: Clerk.Path.ScimDirectory.GroupRoleMappings { .init(contract: contract, scimDirectoryId: scimDirectoryId) }
}

extension Clerk.Path.ScimDirectory.GroupRoleMappings {
    public func list() async throws(Clerk.Failure) -> ClerkContracts2.ScimDirectories.GroupRoleMappings.Reply.List {
        try await self.contract.scimDirectories.groupRoleMappings.list(scimDirectoryId: self.scimDirectoryId)
    }

    public func create(scimGroupId: String, roleId: String, precedence: Int64? = nil) async throws(Clerk.Failure) -> Clerk.SCIMGroupRoleMapping {
        try await self.contract.scimDirectories.groupRoleMappings.create(
            scimDirectoryId: self.scimDirectoryId,
            ClerkContracts2.ScimDirectories.GroupRoleMappings.Request.Create(scimGroupId: scimGroupId, roleId: roleId, precedence: precedence)
        )
    }

    public func replace(
        mappings: [ClerkContracts2.ScimDirectories.GroupRoleMappings.Request.Replace.Mappings]
    ) async throws(Clerk.Failure) -> ClerkContracts2.ScimDirectories.GroupRoleMappings.Reply.Replace {
        try await self.contract.scimDirectories.groupRoleMappings.replace(scimDirectoryId: self.scimDirectoryId, ClerkContracts2.ScimDirectories.GroupRoleMappings.Request.Replace(mappings: mappings))
    }
}
