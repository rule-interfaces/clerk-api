import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Users {
    public struct Ban: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Users {
    public var ban: Clerk.Path.Users.Ban { .init(contract: contract) }
}

extension Clerk.Path.Users.Ban {
    public func create(userIds: [String]) async throws(Clerk.Failure) -> [Clerk.User] { try await self.contract.users.ban.create(ClerkContracts1.Users.Ban.Request.Create(userIds: userIds)) }
}
