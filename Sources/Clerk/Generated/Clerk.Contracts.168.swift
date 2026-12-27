public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.ScimDirectory {
    public struct GroupRoleMapping: Sendable {
        package let contract: ClerkContracts.API
        package let scimDirectoryId: String
        package let mappingId: String
    }
}

extension Clerk.Path.ScimDirectory {
    public func groupRoleMapping(_ mappingId: String) -> Clerk.Path.ScimDirectory.GroupRoleMapping { .init(contract: contract, scimDirectoryId: scimDirectoryId, mappingId: mappingId) }
}

extension Clerk.Path.ScimDirectory.GroupRoleMapping {
    public func delete() async throws(Clerk.Failure) -> ClerkContracts2.ScimDirectories.GroupRoleMappings.Reply.Delete {
        try await self.contract.scimDirectories.groupRoleMappings.delete(scimDirectoryId: self.scimDirectoryId, mappingId: self.mappingId)
    }
}
