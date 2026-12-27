import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Public {
    public struct Interstitial: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Public {
    public var interstitial: Clerk.Path.Public.Interstitial { .init(contract: contract) }
}

extension Clerk.Path.Public.Interstitial {
    public func get(
        frontendApi: String? = nil,
        frontendApi2: String? = nil,
        publishableKey: String? = nil,
        proxyUrl: String? = nil,
        domain: String? = nil,
        signInUrl: String? = nil,
        useDomainForScript: Bool? = nil
    ) async throws(Clerk.Failure) {
        try await self.contract.`public`.interstitial.get(
            ClerkContracts1.Public.Interstitial.Request.GetQuery(
                frontendApi: frontendApi,
                frontendApi2: frontendApi2,
                publishableKey: publishableKey,
                proxyUrl: proxyUrl,
                domain: domain,
                signInUrl: signInUrl,
                useDomainForScript: useDomainForScript
            )
        )
    }
}
