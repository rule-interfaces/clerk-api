import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Directory {
    public struct Group: Sendable {
        package let contract: ClerkContracts.API
        package let directoryId: String
        package let groupId: String
    }
}

extension Clerk.Path.Directory {
    public func group(_ groupId: String) -> Clerk.Path.Directory.Group { .init(contract: contract, directoryId: directoryId, groupId: groupId) }
}

extension Clerk.Path.Directory.Group {
    public func get() async throws(Clerk.Failure) -> Clerk.DirectoryGroup { try await self.contract.directories.groups.get(directoryId: self.directoryId, groupId: self.groupId) }
}
