import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct Passkey: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
        package let passkeyIdentificationId: String
    }
}

extension Clerk.Path.User {
    public func passkey(_ passkeyIdentificationId: String) -> Clerk.Path.User.Passkey { .init(contract: contract, userId: userId, passkeyIdentificationId: passkeyIdentificationId) }
}

extension Clerk.Path.User.Passkey {
    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject {
        try await self.contract.users.passkeys.delete(userId: self.userId, passkeyIdentificationId: self.passkeyIdentificationId)
    }
}
