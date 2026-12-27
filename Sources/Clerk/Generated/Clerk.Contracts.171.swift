public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Directory {
    public struct GroupRoleMappings: Sendable {
        package let contract: ClerkContracts.API
        package let directoryId: String
    }
}

extension Clerk.Path.Directory {
    public var groupRoleMappings: Clerk.Path.Directory.GroupRoleMappings { .init(contract: contract, directoryId: directoryId) }
}

extension Clerk.Path.Directory.GroupRoleMappings {
    public func list() async throws(Clerk.Failure) -> ClerkContracts2.Directories.GroupRoleMappings.Reply.List {
        try await self.contract.directories.groupRoleMappings.list(directoryId: self.directoryId)
    }

    public func create(roleId: String, directoryGroupId: String? = nil, scimGroupId: String? = nil, precedence: Int64? = nil) async throws(Clerk.Failure) -> Clerk.DirectoryGroupRoleMapping {
        try await self.contract.directories.groupRoleMappings.create(
            directoryId: self.directoryId,
            ClerkContracts2.Directories.GroupRoleMappings.Request.Create(roleId: roleId, directoryGroupId: directoryGroupId, scimGroupId: scimGroupId, precedence: precedence)
        )
    }

    public func replace(mappings: [ClerkContracts2.Directories.GroupRoleMappings.Request.Replace.Mappings]) async throws(Clerk.Failure) -> ClerkContracts2.Directories.GroupRoleMappings.Reply.Replace {
        try await self.contract.directories.groupRoleMappings.replace(directoryId: self.directoryId, ClerkContracts2.Directories.GroupRoleMappings.Request.Replace(mappings: mappings))
    }
}
