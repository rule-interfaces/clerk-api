public import Clerk_Types

extension Clerk.Path.OrganizationRole {
    public struct Permissions: Sendable {
        package let contract: ClerkContracts.API
        package let organizationRoleId: String
    }
}

extension Clerk.Path.OrganizationRole {
    public var permissions: Clerk.Path.OrganizationRole.Permissions { .init(contract: contract, organizationRoleId: organizationRoleId) }
}
