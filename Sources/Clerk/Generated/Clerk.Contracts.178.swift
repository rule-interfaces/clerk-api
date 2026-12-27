public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.ApiKey {
    public struct Secret: Sendable {
        package let contract: ClerkContracts.API
        package let apiKeyId: String
    }
}

extension Clerk.Path.ApiKey {
    public var secret: Clerk.Path.ApiKey.Secret { .init(contract: contract, apiKeyId: apiKeyId) }
}

extension Clerk.Path.ApiKey.Secret {
    public func get() async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Secret.Reply.Get { try await self.contract.apiKeys.secret.get(apiKeyId: self.apiKeyId) }
}
