public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Directory {
    public struct Groups: Sendable {
        package let contract: ClerkContracts.API
        package let directoryId: String
    }
}

extension Clerk.Path.Directory {
    public var groups: Clerk.Path.Directory.Groups { .init(contract: contract, directoryId: directoryId) }
}

extension Clerk.Path.Directory.Groups {
    public func list(limit: Int64? = nil, startingAfter: String? = nil, endingBefore: String? = nil) async throws(Clerk.Failure) -> ClerkContracts2.Directories.Groups.Reply.List {
        try await self.contract.directories.groups.list(
            directoryId: self.directoryId,
            ClerkContracts2.Directories.Groups.Request.ListQuery(limit: limit, startingAfter: startingAfter, endingBefore: endingBefore)
        )
    }
}
