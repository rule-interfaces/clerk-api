import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct SsoBypassAllowlistUser: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path {
    public func ssoBypassAllowlistUser(_ userId: String) -> Clerk.Path.SsoBypassAllowlistUser { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.SsoBypassAllowlistUser {
    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.ssoBypassAllowlistUsers.delete(userId: self.userId) }
}
