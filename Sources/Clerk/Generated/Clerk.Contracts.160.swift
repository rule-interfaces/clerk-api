import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct WaitlistEntry: Sendable {
        package let contract: ClerkContracts.API
        package let waitlistEntryId: String
    }
}

extension Clerk.Path {
    public func waitlistEntry(_ waitlistEntryId: String) -> Clerk.Path.WaitlistEntry { .init(contract: contract, waitlistEntryId: waitlistEntryId) }
}

extension Clerk.Path.WaitlistEntry {
    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.waitlistEntries.delete(waitlistEntryId: self.waitlistEntryId) }

    public func invite(ignoreExisting: Bool? = nil) async throws(Clerk.Failure) -> Clerk.WaitlistEntry {
        try await self.contract.waitlistEntries.invite(waitlistEntryId: self.waitlistEntryId, ClerkContracts2.WaitlistEntries.Request.Invite(ignoreExisting: ignoreExisting))
    }

    public func reject() async throws(Clerk.Failure) -> Clerk.WaitlistEntry { try await self.contract.waitlistEntries.reject(waitlistEntryId: self.waitlistEntryId) }
}
