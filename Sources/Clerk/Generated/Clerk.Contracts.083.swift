public import Clerk_Contracts_2
public import Clerk_Types
public import JSON

extension Clerk.Path {
    public struct ApiKeys: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var apiKeys: Clerk.Path.ApiKeys { .init(contract: contract) }
}

extension Clerk.Path.ApiKeys {
    public func list(
        subject: String,
        type: String? = nil,
        includeInvalid: ClerkContracts2.ApiKeys.Request.ListQuery.IncludeInvalid? = nil,
        limit: Double? = nil,
        offset: Double? = nil,
        query: String? = nil
    ) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Reply.List {
        try await self.contract.apiKeys.list(ClerkContracts2.ApiKeys.Request.ListQuery(subject: subject, type: type, includeInvalid: includeInvalid, limit: limit, offset: offset, query: query))
    }

    public func create(
        name: String,
        subject: String,
        type: String? = nil,
        description: String? = nil,
        claims: JSON? = nil,
        scopes: [String]? = nil,
        createdBy: String? = nil,
        secondsUntilExpiration: Double? = nil
    ) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Reply.Create {
        try await self.contract.apiKeys.create(
            ClerkContracts2.ApiKeys.Request.Create(
                name: name,
                subject: subject,
                type: type,
                description: description,
                claims: claims,
                scopes: scopes,
                createdBy: createdBy,
                secondsUntilExpiration: secondsUntilExpiration
            )
        )
    }
}
