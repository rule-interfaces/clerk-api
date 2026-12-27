public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct Instance: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var instance: Clerk.Path.Instance { .init(contract: contract) }
}

extension Clerk.Path.Instance {
    public func get() async throws(Clerk.Failure) -> Clerk.Instance { try await self.contract.instance.get() }

    public func update(
        testMode: Bool? = nil,
        hibp: Bool? = nil,
        supportEmail: String? = nil,
        clerkJsVersion: String? = nil,
        developmentOrigin: String? = nil,
        allowedOrigins: [String]? = nil,
        allowedSubdomains: [String]? = nil,
        subdomainAllowlistEnabled: Bool? = nil,
        cookielessDev: Bool? = nil,
        urlBasedSessionSyncing: Bool? = nil,
        preferredSignInStrategyWhenPasswordRequired: ClerkContracts1.Instance.Request.Update.PreferredSignInStrategyWhenPasswordRequired? = nil
    ) async throws(Clerk.Failure) {
        try await self.contract.instance.update(
            ClerkContracts1.Instance.Request.Update(
                testMode: testMode,
                hibp: hibp,
                supportEmail: supportEmail,
                clerkJsVersion: clerkJsVersion,
                developmentOrigin: developmentOrigin,
                allowedOrigins: allowedOrigins,
                allowedSubdomains: allowedSubdomains,
                subdomainAllowlistEnabled: subdomainAllowlistEnabled,
                cookielessDev: cookielessDev,
                urlBasedSessionSyncing: urlBasedSessionSyncing,
                preferredSignInStrategyWhenPasswordRequired: preferredSignInStrategyWhenPasswordRequired
            )
        )
    }
}
