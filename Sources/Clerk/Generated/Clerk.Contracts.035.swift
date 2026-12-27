import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Instance {
    public struct OrganizationSettings: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Instance {
    public var organizationSettings: Clerk.Path.Instance.OrganizationSettings { .init(contract: contract) }
}

extension Clerk.Path.Instance.OrganizationSettings {
    public func get() async throws(Clerk.Failure) -> Clerk.OrganizationSettings { try await self.contract.instance.organizationSettings.get() }

    public func update(
        enabled: Bool? = nil,
        maxAllowedMemberships: Int64? = nil,
        adminDeleteEnabled: Bool? = nil,
        domainsEnabled: Bool? = nil,
        slugDisabled: Bool? = nil,
        domainsEnrollmentModes: [String]? = nil,
        creatorRoleId: String? = nil,
        domainsDefaultRoleId: String? = nil
    ) async throws(Clerk.Failure) -> Clerk.OrganizationSettings {
        try await self.contract.instance.organizationSettings.update(
            ClerkContracts1.Instance.OrganizationSettings.Request.Update(
                enabled: enabled,
                maxAllowedMemberships: maxAllowedMemberships,
                adminDeleteEnabled: adminDeleteEnabled,
                domainsEnabled: domainsEnabled,
                slugDisabled: slugDisabled,
                domainsEnrollmentModes: domainsEnrollmentModes,
                creatorRoleId: creatorRoleId,
                domainsDefaultRoleId: domainsDefaultRoleId
            )
        )
    }
}
