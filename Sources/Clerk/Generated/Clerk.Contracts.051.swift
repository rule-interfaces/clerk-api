public import Clerk_Contracts_2

extension Clerk.Path {
    public struct SamlConnections: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var samlConnections: Clerk.Path.SamlConnections { .init(contract: contract) }
}

extension Clerk.Path.SamlConnections {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(limit: Int64? = nil, offset: Int64? = nil, query: String? = nil, orderBy: String? = nil, organizationId: [String]? = nil) async throws(Clerk.Failure) -> Clerk.SAMLConnections {
        try await self.contract.samlConnections.list(ClerkContracts2.SamlConnections.Request.ListQuery(limit: limit, offset: offset, query: query, orderBy: orderBy, organizationId: organizationId))
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        name: String,
        provider: ClerkContracts2.SamlConnections.Request.Create.Provider,
        domain: String? = nil,
        domains: [String]? = nil,
        idpEntityId: String? = nil,
        idpSsoUrl: String? = nil,
        idpCertificate: String? = nil,
        idpCertificates: [String]? = nil,
        idpMetadataUrl: String? = nil,
        idpMetadata: String? = nil,
        organizationId: String? = nil,
        attributeMapping: ClerkContracts2.SamlConnections.Request.Create.AttributeMapping? = nil,
        forceAuthn: Bool? = nil,
        loginHint: ClerkContracts2.SamlConnections.Request.Create.LoginHint? = nil
    ) async throws(Clerk.Failure) -> Clerk.SAMLConnection {
        try await self.contract.samlConnections.create(
            ClerkContracts2.SamlConnections.Request.Create(
                name: name,
                provider: provider,
                domain: domain,
                domains: domains,
                idpEntityId: idpEntityId,
                idpSsoUrl: idpSsoUrl,
                idpCertificate: idpCertificate,
                idpCertificates: idpCertificates,
                idpMetadataUrl: idpMetadataUrl,
                idpMetadata: idpMetadata,
                organizationId: organizationId,
                attributeMapping: attributeMapping,
                forceAuthn: forceAuthn,
                loginHint: loginHint
            )
        )
    }
}
