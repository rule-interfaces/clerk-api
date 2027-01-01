public import Clerk_Contracts_2

extension Clerk.Path {
    public struct SamlConnection: Sendable {
        package let contract: ClerkContracts.API
        package let samlConnectionId: String
    }
}

extension Clerk.Path {
    public func samlConnection(_ samlConnectionId: String) -> Clerk.Path.SamlConnection { .init(contract: contract, samlConnectionId: samlConnectionId) }
}

extension Clerk.Path.SamlConnection {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Clerk.Failure) -> Clerk.SAMLConnection { try await self.contract.samlConnections.get(samlConnectionId: self.samlConnectionId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        name: String? = nil,
        domain: String? = nil,
        domains: [String]? = nil,
        idpEntityId: String? = nil,
        idpSsoUrl: String? = nil,
        idpCertificate: String? = nil,
        idpCertificates: [String]? = nil,
        idpMetadataUrl: String? = nil,
        idpMetadata: String? = nil,
        organizationId: String? = nil,
        attributeMapping: ClerkContracts2.SamlConnections.Request.Update.AttributeMapping? = nil,
        active: Bool? = nil,
        syncUserAttributes: Bool? = nil,
        allowSubdomains: Bool? = nil,
        allowIdpInitiated: Bool? = nil,
        disableAdditionalIdentifications: Bool? = nil,
        allowOrganizationAccountLinking: Bool? = nil,
        forceAuthn: Bool? = nil,
        loginHint: ClerkContracts2.SamlConnections.Request.Update.LoginHint? = nil,
        consentVerifiedDomainsDeletion: Bool? = nil
    ) async throws(Clerk.Failure) -> Clerk.SAMLConnection {
        try await self.contract.samlConnections.update(
            samlConnectionId: self.samlConnectionId,
            ClerkContracts2.SamlConnections.Request.Update(
                name: name,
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
                active: active,
                syncUserAttributes: syncUserAttributes,
                allowSubdomains: allowSubdomains,
                allowIdpInitiated: allowIdpInitiated,
                disableAdditionalIdentifications: disableAdditionalIdentifications,
                allowOrganizationAccountLinking: allowOrganizationAccountLinking,
                forceAuthn: forceAuthn,
                loginHint: loginHint,
                consentVerifiedDomainsDeletion: consentVerifiedDomainsDeletion
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.samlConnections.delete(samlConnectionId: self.samlConnectionId) }
}
