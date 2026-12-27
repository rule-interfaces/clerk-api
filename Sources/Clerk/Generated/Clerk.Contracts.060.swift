public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.WaitlistEntries {
    public struct Bulk: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.WaitlistEntries {
    public var bulk: Clerk.Path.WaitlistEntries.Bulk { .init(contract: contract) }
}

extension Clerk.Path.WaitlistEntries.Bulk {
    public func create(_ request: [ClerkContracts2.WaitlistEntries.Bulk.Request.CreateBody]) async throws(Clerk.Failure) -> [Clerk.WaitlistEntry] {
        try await self.contract.waitlistEntries.bulk.create(request)
    }
}
