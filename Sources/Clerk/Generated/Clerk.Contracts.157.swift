public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct EnterpriseConnection: Sendable {
        package let contract: ClerkContracts.API
        package let enterpriseConnectionId: String
    }
}

extension Clerk.Path {
    public func enterpriseConnection(_ enterpriseConnectionId: String) -> Clerk.Path.EnterpriseConnection { .init(contract: contract, enterpriseConnectionId: enterpriseConnectionId) }
}

extension Clerk.Path.EnterpriseConnection {
    public func get() async throws(Clerk.Failure) -> Clerk.EnterpriseConnection { try await self.contract.enterpriseConnections.get(enterpriseConnectionId: self.enterpriseConnectionId) }

    public func update(
        name: String? = nil,
        domains: [String]? = nil,
        active: Bool? = nil,
        syncUserAttributes: Bool? = nil,
        disableAdditionalIdentifications: Bool? = nil,
        allowOrganizationAccountLinking: Bool? = nil,
        organizationId: String? = nil,
        saml: ClerkContracts2.EnterpriseConnections.Request.Update.Saml? = nil,
        oidc: ClerkContracts2.EnterpriseConnections.Request.Update.Oidc? = nil,
        customAttributes: [ClerkContracts2.EnterpriseConnections.Request.Update.CustomAttributes]? = nil
    ) async throws(Clerk.Failure) -> Clerk.EnterpriseConnection {
        try await self.contract.enterpriseConnections.update(
            enterpriseConnectionId: self.enterpriseConnectionId,
            ClerkContracts2.EnterpriseConnections.Request.Update(
                name: name,
                domains: domains,
                active: active,
                syncUserAttributes: syncUserAttributes,
                disableAdditionalIdentifications: disableAdditionalIdentifications,
                allowOrganizationAccountLinking: allowOrganizationAccountLinking,
                organizationId: organizationId,
                saml: saml,
                oidc: oidc,
                customAttributes: customAttributes
            )
        )
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.enterpriseConnections.delete(enterpriseConnectionId: self.enterpriseConnectionId) }
}
