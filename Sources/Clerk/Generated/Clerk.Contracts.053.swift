import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct SsoBypassAllowlistUsers: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var ssoBypassAllowlistUsers: Clerk.Path.SsoBypassAllowlistUsers { .init(contract: contract) }
}

extension Clerk.Path.SsoBypassAllowlistUsers {
    public func list(enterpriseConnectionId: String? = nil) async throws(Clerk.Failure) -> [Clerk.SSOBypassAllowlistUser] {
        try await self.contract.ssoBypassAllowlistUsers.list(ClerkContracts2.SsoBypassAllowlistUsers.Request.ListQuery(enterpriseConnectionId: enterpriseConnectionId))
    }

    public func create(userId: String) async throws(Clerk.Failure) -> Clerk.SSOBypassAllowlistUser {
        try await self.contract.ssoBypassAllowlistUsers.create(ClerkContracts2.SsoBypassAllowlistUsers.Request.Create(userId: userId))
    }
}
