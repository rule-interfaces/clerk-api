public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct AdminPortalLinkToken: Sendable {
        package let contract: ClerkContracts.API
        package let adminPortalLinkTokenId: String
    }
}

extension Clerk.Path {
    public func adminPortalLinkToken(_ adminPortalLinkTokenId: String) -> Clerk.Path.AdminPortalLinkToken { .init(contract: contract, adminPortalLinkTokenId: adminPortalLinkTokenId) }
}

extension Clerk.Path.AdminPortalLinkToken {
    public func revoke(revocationReason: String? = nil) async throws(Clerk.Failure) -> ClerkContracts2.AdminPortalLinkTokens.Reply.Revoke {
        try await self.contract.adminPortalLinkTokens.revoke(
            adminPortalLinkTokenId: self.adminPortalLinkTokenId,
            ClerkContracts2.AdminPortalLinkTokens.Request.Revoke(revocationReason: revocationReason)
        )
    }
}
