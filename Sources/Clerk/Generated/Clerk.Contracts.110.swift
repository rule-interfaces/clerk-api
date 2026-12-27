import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User.Password {
    public struct UnsetCompromised: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User.Password {
    public var unsetCompromised: Clerk.Path.User.Password.UnsetCompromised { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.Password.UnsetCompromised {
    public func create() async throws(Clerk.Failure) -> Clerk.User { try await self.contract.users.password.unsetCompromised.create(userId: self.userId) }
}
