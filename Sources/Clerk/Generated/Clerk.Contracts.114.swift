import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.User {
    public struct BiometricCredential: Sendable {
        package let contract: ClerkContracts.API
        package let userId: String
        package let biometricCredentialId: String
    }
}

extension Clerk.Path.User {
    public func biometricCredential(_ biometricCredentialId: String) -> Clerk.Path.User.BiometricCredential { .init(contract: contract, userId: userId, biometricCredentialId: biometricCredentialId) }
}

extension Clerk.Path.User.BiometricCredential {
    public func delete() async throws(Clerk.Failure) -> Clerk.BiometricCredential {
        try await self.contract.users.biometricCredentials.delete(userId: self.userId, biometricCredentialId: self.biometricCredentialId)
    }
}
