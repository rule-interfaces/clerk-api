import Clerk_Contracts_1
public import Clerk_Types
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart

extension Clerk.Path.Organization {
    public struct Logo: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
    }
}

extension Clerk.Path.Organization {
    public var logo: Clerk.Path.Organization.Logo { .init(contract: contract, organizationId: organizationId) }
}

extension Clerk.Path.Organization.Logo {
    public func replace(file: HTTP.Body.Multipart.File, uploaderUserId: String? = nil) async throws(Clerk.Failure) -> Clerk.OrganizationWithLogo {
        try await self.contract.organizations.logo.replace(organizationId: self.organizationId, ClerkContracts1.Organizations.Logo.Request.Replace(file: file, uploaderUserId: uploaderUserId))
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.Organization { try await self.contract.organizations.logo.delete(organizationId: self.organizationId) }
}
