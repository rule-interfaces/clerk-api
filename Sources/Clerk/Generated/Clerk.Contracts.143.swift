import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Organization {
    public struct Domains: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
    }
}

extension Clerk.Path.Organization {
    public var domains: Clerk.Path.Organization.Domains { .init(contract: contract, organizationId: organizationId) }
}

extension Clerk.Path.Organization.Domains {
    public func list(verified: String? = nil, enrollmentMode: String? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> Clerk.OrganizationDomains {
        try await self.contract.organizations.domains.list(
            organizationId: self.organizationId,
            ClerkContracts1.Organizations.Domains.Request.ListQuery(verified: verified, enrollmentMode: enrollmentMode, limit: limit, offset: offset)
        )
    }

    public func create(name: String? = nil, enrollmentMode: String? = nil, verified: Bool? = nil) async throws(Clerk.Failure) -> Clerk.OrganizationDomain {
        try await self.contract.organizations.domains.create(
            organizationId: self.organizationId,
            ClerkContracts1.Organizations.Domains.Request.Create(name: name, enrollmentMode: enrollmentMode, verified: verified)
        )
    }
}
