public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct WaitlistEntries: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var waitlistEntries: Clerk.Path.WaitlistEntries { .init(contract: contract) }
}

extension Clerk.Path.WaitlistEntries {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        query: String? = nil,
        status: ClerkContracts2.WaitlistEntries.Request.ListQuery.Status? = nil,
        orderBy: String? = nil
    ) async throws(Clerk.Failure) -> ClerkContracts2.WaitlistEntries.Reply.List {
        try await self.contract.waitlistEntries.list(ClerkContracts2.WaitlistEntries.Request.ListQuery(limit: limit, offset: offset, query: query, status: status, orderBy: orderBy))
    }

    public func create(emailAddress: String, notify: Bool? = nil) async throws(Clerk.Failure) -> Clerk.WaitlistEntry {
        try await self.contract.waitlistEntries.create(ClerkContracts2.WaitlistEntries.Request.Create(emailAddress: emailAddress, notify: notify))
    }
}
