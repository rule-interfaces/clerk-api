import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Organization {
    public struct Domain: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
        package let domainId: String
    }
}

extension Clerk.Path.Organization {
    public func domain(_ domainId: String) -> Clerk.Path.Organization.Domain { .init(contract: contract, organizationId: organizationId, domainId: domainId) }
}

extension Clerk.Path.Organization.Domain {
    public func update(enrollmentMode: String? = nil, verified: Bool? = nil) async throws(Clerk.Failure) -> Clerk.OrganizationDomain {
        try await self.contract.organizations.domains.update(
            organizationId: self.organizationId,
            domainId: self.domainId,
            ClerkContracts1.Organizations.Domains.Request.Update(enrollmentMode: enrollmentMode, verified: verified)
        )
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.organizations.domains.delete(organizationId: self.organizationId, domainId: self.domainId) }

    public func verifyOwnership() async throws(Clerk.Failure) -> Clerk.OrganizationDomain {
        try await self.contract.organizations.domains.verifyOwnership(organizationId: self.organizationId, domainId: self.domainId)
    }
}
