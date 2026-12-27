public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct BiometricCredentials: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
    }
}

extension Clerk.Path.User {
    public var biometricCredentials: Clerk.Path.User.BiometricCredentials { .init(contract: contract, userId: userId) }
}

extension Clerk.Path.User.BiometricCredentials {
    public func list() async throws(Clerk.Failure) -> ClerkContracts1.Users.BiometricCredentials.Reply.List { try await self.contract.users.biometricCredentials.list(userId: self.userId) }
}
