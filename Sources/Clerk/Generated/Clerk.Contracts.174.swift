public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Directory {
    public struct GroupRoleMapping: Sendable {
        package let contract: ClerkContracts.API
        package let directoryId: String
        package let mappingId: String
    }
}

extension Clerk.Path.Directory {
    public func groupRoleMapping(_ mappingId: String) -> Clerk.Path.Directory.GroupRoleMapping { .init(contract: contract, directoryId: directoryId, mappingId: mappingId) }
}

extension Clerk.Path.Directory.GroupRoleMapping {
    public func delete() async throws(Clerk.Failure) -> ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete {
        try await self.contract.directories.groupRoleMappings.delete(directoryId: self.directoryId, mappingId: self.mappingId)
    }
}
