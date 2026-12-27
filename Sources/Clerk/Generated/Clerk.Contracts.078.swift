public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Logs.Group {
    public struct Events: Sendable {
        package let contract: ClerkContracts.API
        package let groupId: String
    }
}

extension Clerk.Path.Logs.Group {
    public var events: Clerk.Path.Logs.Group.Events { .init(contract: contract, groupId: groupId) }
}

extension Clerk.Path.Logs.Group.Events {
    public func list(startedAt: Int64? = nil, limit: Int64? = nil, startingAfter: String? = nil) async throws(Clerk.Failure) -> ClerkContracts2.Logs.Groups.Events.Reply.List {
        try await self.contract.logs.groups.events.list(groupId: self.groupId, ClerkContracts2.Logs.Groups.Events.Request.ListQuery(startedAt: startedAt, limit: limit, startingAfter: startingAfter))
    }
}
