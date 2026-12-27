public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct EnterpriseConnections: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var enterpriseConnections: Clerk.Path.EnterpriseConnections { .init(contract: contract) }
}

extension Clerk.Path.EnterpriseConnections {
    public func list(limit: Int64? = nil, offset: Int64? = nil, organizationId: String? = nil, active: Bool? = nil) async throws(Clerk.Failure) -> Clerk.EnterpriseConnections {
        try await self.contract.enterpriseConnections.list(ClerkContracts2.EnterpriseConnections.Request.ListQuery(limit: limit, offset: offset, organizationId: organizationId, active: active))
    }

    public func create(
        name: String,
        provider: ClerkContracts2.EnterpriseConnections.Request.Create.Provider,
        domains: [String],
        organizationId: String? = nil,
        allowOrganizationAccountLinking: Bool? = nil,
        active: Bool? = nil,
        saml: ClerkContracts2.EnterpriseConnections.Request.Create.Saml? = nil,
        oidc: ClerkContracts2.EnterpriseConnections.Request.Create.Oidc? = nil,
        customAttributes: [ClerkContracts2.EnterpriseConnections.Request.Create.CustomAttributes]? = nil
    ) async throws(Clerk.Failure) -> Clerk.EnterpriseConnection {
        try await self.contract.enterpriseConnections.create(
            ClerkContracts2.EnterpriseConnections.Request.Create(
                name: name,
                provider: provider,
                domains: domains,
                organizationId: organizationId,
                allowOrganizationAccountLinking: allowOrganizationAccountLinking,
                active: active,
                saml: saml,
                oidc: oidc,
                customAttributes: customAttributes
            )
        )
    }
}
