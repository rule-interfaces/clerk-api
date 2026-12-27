public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Directory.Group {
    public struct Members: Sendable {
        package let contract: ClerkContracts.API
        package let directoryId: String
        package let groupId: String
    }
}

extension Clerk.Path.Directory.Group {
    public var members: Clerk.Path.Directory.Group.Members { .init(contract: contract, directoryId: directoryId, groupId: groupId) }
}

extension Clerk.Path.Directory.Group.Members {
    public func list(limit: Int64? = nil, startingAfter: String? = nil) async throws(Clerk.Failure) -> ClerkContracts2.Directories.Groups.Members.Reply.List {
        try await self.contract.directories.groups.members.list(
            directoryId: self.directoryId,
            groupId: self.groupId,
            ClerkContracts2.Directories.Groups.Members.Request.ListQuery(limit: limit, startingAfter: startingAfter)
        )
    }
}
