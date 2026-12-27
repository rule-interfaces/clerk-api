import Clerk_Contracts_1
public import Clerk_Types
public import JSON

extension Clerk.Path.Organization {
    public struct Metadata: Sendable {
        package let contract: ClerkContracts.API
        package let organizationId: String
    }
}

extension Clerk.Path.Organization {
    public var metadata: Clerk.Path.Organization.Metadata { .init(contract: contract, organizationId: organizationId) }
}

extension Clerk.Path.Organization.Metadata {
    public func replace(publicMetadata: JSON? = nil, privateMetadata: JSON? = nil) async throws(Clerk.Failure) -> Clerk.Organization {
        try await self.contract.organizations.metadata.replace(
            organizationId: self.organizationId,
            ClerkContracts1.Organizations.Metadata.Request.Replace(publicMetadata: publicMetadata, privateMetadata: privateMetadata)
        )
    }

    public func update(publicMetadata: JSON? = nil, privateMetadata: JSON? = nil) async throws(Clerk.Failure) -> Clerk.Organization {
        try await self.contract.organizations.metadata.update(
            organizationId: self.organizationId,
            ClerkContracts1.Organizations.Metadata.Request.Update(publicMetadata: publicMetadata, privateMetadata: privateMetadata)
        )
    }
}
