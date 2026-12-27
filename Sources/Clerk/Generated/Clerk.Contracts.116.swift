import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct ExternalAccount: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
        package let externalAccountId: String
    }
}

extension Clerk.Path.User {
    public func externalAccount(_ externalAccountId: String) -> Clerk.Path.User.ExternalAccount { .init(contract: contract, userId: userId, externalAccountId: externalAccountId) }
}

extension Clerk.Path.User.ExternalAccount {
    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.users.externalAccounts.delete(userId: self.userId, externalAccountId: self.externalAccountId) }
}
