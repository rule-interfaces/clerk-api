import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Instance {
    public struct Restrictions: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Instance {
    public var restrictions: Clerk.Path.Instance.Restrictions { .init(contract: contract) }
}

extension Clerk.Path.Instance.Restrictions {
    public func update(
        allowlist: Bool? = nil,
        blocklist: Bool? = nil,
        allowlistBlocklistDisabledOnSignIn: Bool? = nil,
        blockEmailSubaddresses: Bool? = nil,
        blockDisposableEmailDomains: Bool? = nil
    ) async throws(Clerk.Failure) -> Clerk.InstanceRestrictions {
        try await self.contract.instance.restrictions.update(
            ClerkContracts1.Instance.Restrictions.Request.Update(
                allowlist: allowlist,
                blocklist: blocklist,
                allowlistBlocklistDisabledOnSignIn: allowlistBlocklistDisabledOnSignIn,
                blockEmailSubaddresses: blockEmailSubaddresses,
                blockDisposableEmailDomains: blockDisposableEmailDomains
            )
        )
    }
}
