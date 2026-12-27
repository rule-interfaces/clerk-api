public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct Invitation: Sendable {
        package let contract: ClerkContracts.API
        package let invitationId: String
    }
}

extension Clerk.Path {
    public func invitation(_ invitationId: String) -> Clerk.Path.Invitation { .init(contract: contract, invitationId: invitationId) }
}

extension Clerk.Path.Invitation {
    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.invitations.delete(invitationId: self.invitationId) }

    public func revoke() async throws(Clerk.Failure) -> ClerkContracts1.Invitations.Reply.Revoke { try await self.contract.invitations.revoke(invitationId: self.invitationId) }
}
