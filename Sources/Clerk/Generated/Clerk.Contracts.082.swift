public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct AdminPortalLinkTokens: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var adminPortalLinkTokens: Clerk.Path.AdminPortalLinkTokens { .init(contract: contract) }
}

extension Clerk.Path.AdminPortalLinkTokens {
    public func create(
        organizationId: String? = nil,
        itContactId: String? = nil,
        scopes: [String]? = nil,
        secondsUntilExpiration: Int64? = nil
    ) async throws(Clerk.Failure) -> ClerkContracts2.AdminPortalLinkTokens.Reply.Create {
        try await self.contract.adminPortalLinkTokens.create(
            ClerkContracts2.AdminPortalLinkTokens.Request.Create(organizationId: organizationId, itContactId: itContactId, scopes: scopes, secondsUntilExpiration: secondsUntilExpiration)
        )
    }
}
