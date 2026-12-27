import Clerk_Contracts_1
public import Clerk_Types
public import JSON

extension Clerk.Path {
    public struct JwtTemplates: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var jwtTemplates: Clerk.Path.JwtTemplates { .init(contract: contract) }
}

extension Clerk.Path.JwtTemplates {
    public func list(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> [Clerk.JWTTemplate] {
        try await self.contract.jwtTemplates.list(ClerkContracts1.JwtTemplates.Request.ListQuery(paginated: paginated, limit: limit, offset: offset))
    }

    public func create(
        name: String,
        claims: JSON,
        lifetime: Int64? = nil,
        allowedClockSkew: Int64? = nil,
        customSigningKey: Bool? = nil,
        signingAlgorithm: String? = nil,
        signingKey: String? = nil
    ) async throws(Clerk.Failure) -> Clerk.JWTTemplate {
        try await self.contract.jwtTemplates.create(
            ClerkContracts1.JwtTemplates.Request.Create(
                name: name,
                claims: claims,
                lifetime: lifetime,
                allowedClockSkew: allowedClockSkew,
                customSigningKey: customSigningKey,
                signingAlgorithm: signingAlgorithm,
                signingKey: signingKey
            )
        )
    }
}
