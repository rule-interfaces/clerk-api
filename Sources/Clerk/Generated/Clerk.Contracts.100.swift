public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct Mfa: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var mfa: Clerk.Path.User.Mfa { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.Mfa {
    public func delete() async throws(Clerk.Failure) -> ClerkContracts1.Users.Mfa.Reply.Delete { try await self.contract.users.mfa.delete(userId: self.userId) }
}
