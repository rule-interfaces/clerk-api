import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Users {
    public struct Unban: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Users {
    public var unban: Clerk.Path.Users.Unban { .init(contract: contract) }
}

extension Clerk.Path.Users.Unban {
    public func create(userIds: [String]) async throws(Clerk.Failure) -> [Clerk.User] { try await self.contract.users.unban.create(ClerkContracts1.Users.Unban.Request.Create(userIds: userIds)) }
}
