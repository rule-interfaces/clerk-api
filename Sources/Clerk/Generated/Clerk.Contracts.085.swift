public import Clerk_Contracts_2
public import Clerk_Types
public import JSON

extension Clerk.Path {
    public struct M2mTokens: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var m2mTokens: Clerk.Path.M2mTokens { .init(contract: contract) }
}

extension Clerk.Path.M2mTokens {
    public func list(subject: String, revoked: Bool? = nil, expired: Bool? = nil, limit: Double? = nil, offset: Double? = nil) async throws(Clerk.Failure) -> ClerkContracts2.M2mTokens.Reply.List {
        try await self.contract.m2mTokens.list(ClerkContracts2.M2mTokens.Request.ListQuery(subject: subject, revoked: revoked, expired: expired, limit: limit, offset: offset))
    }

    public func create(
        tokenFormat: ClerkContracts2.M2mTokens.Request.Create.TokenFormat? = nil,
        secondsUntilExpiration: Double? = nil,
        claims: JSON? = nil,
        minRemainingTtlSeconds: Int64? = nil
    ) async throws(Clerk.Failure) -> ClerkContracts2.M2mTokens.Reply.Create {
        try await self.contract.m2mTokens.create(
            ClerkContracts2.M2mTokens.Request.Create(tokenFormat: tokenFormat, secondsUntilExpiration: secondsUntilExpiration, claims: claims, minRemainingTtlSeconds: minRemainingTtlSeconds)
        )
    }
}
