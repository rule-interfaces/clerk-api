public import Clerk_Contracts_2
public import Clerk_Types
public import JSON

extension Clerk.Path {
    public struct ApiKey: Sendable {
        package let contract: ClerkContracts.API
        package let apiKeyId: String
    }
}

extension Clerk.Path {
    public func apiKey(_ apiKeyId: String) -> Clerk.Path.ApiKey { .init(contract: contract, apiKeyId: apiKeyId) }
}

extension Clerk.Path.ApiKey {
    public func get() async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Reply.Get { try await self.contract.apiKeys.get(apiKeyId: self.apiKeyId) }

    public func update(
        claims: JSON? = nil,
        scopes: [String]? = nil,
        description: String? = nil,
        subject: String? = nil,
        secondsUntilExpiration: Double? = nil
    ) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Reply.Update {
        try await self.contract.apiKeys.update(
            apiKeyId: self.apiKeyId,
            ClerkContracts2.ApiKeys.Request.Update(claims: claims, scopes: scopes, description: description, subject: subject, secondsUntilExpiration: secondsUntilExpiration)
        )
    }

    public func delete() async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Reply.Delete { try await self.contract.apiKeys.delete(apiKeyId: self.apiKeyId) }

    public func revoke(revocationReason: String? = nil) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Reply.Revoke {
        try await self.contract.apiKeys.revoke(apiKeyId: self.apiKeyId, ClerkContracts2.ApiKeys.Request.Revoke(revocationReason: revocationReason))
    }
}
