public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct Totp: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var totp: Clerk.Path.User.Totp { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.Totp {
    public func delete() async throws(Clerk.Failure) -> ClerkContracts1.Users.Totp.Reply.Delete { try await self.contract.users.totp.delete(userId: self.userId) }
}
