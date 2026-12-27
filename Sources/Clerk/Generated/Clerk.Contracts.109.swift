import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User.Password {
    public struct SetCompromised: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User.Password {
    public var setCompromised: Clerk.Path.User.Password.SetCompromised { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.Password.SetCompromised {
    public func create(revokeAllSessions: Bool? = nil) async throws(Clerk.Failure) -> Clerk.User {
        try await self.contract.users.password.setCompromised.create(userId: self.userId, ClerkContracts1.Users.Password.SetCompromised.Request.Create(revokeAllSessions: revokeAllSessions))
    }
}
