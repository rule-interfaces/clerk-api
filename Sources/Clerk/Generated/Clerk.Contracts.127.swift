import Clerk_Contracts_1
public import Clerk_Types
public import JSON

extension Clerk.Path {
    public struct JwtTemplate: Sendable {
        package let contract: ClerkContracts.API
        package let templateId: String
    }
}

extension Clerk.Path {
    public func jwtTemplate(_ templateId: String) -> Clerk.Path.JwtTemplate { .init(contract: contract, templateId: templateId) }
}

extension Clerk.Path.JwtTemplate {
    public func get() async throws(Clerk.Failure) -> Clerk.JWTTemplate { try await self.contract.jwtTemplates.get(templateId: self.templateId) }

    public func update(
        name: String,
        claims: JSON,
        lifetime: Int64? = nil,
        allowedClockSkew: Int64? = nil,
        customSigningKey: Bool? = nil,
        signingAlgorithm: String? = nil,
        signingKey: String? = nil
    ) async throws(Clerk.Failure) -> Clerk.JWTTemplate {
        try await self.contract.jwtTemplates.update(
            templateId: self.templateId,
            ClerkContracts1.JwtTemplates.Request.Update(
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

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.jwtTemplates.delete(templateId: self.templateId) }
}
