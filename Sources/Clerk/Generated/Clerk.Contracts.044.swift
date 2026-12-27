import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct ProxyChecks: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var proxyChecks: Clerk.Path.ProxyChecks { .init(contract: contract) }
}

extension Clerk.Path.ProxyChecks {
    public func create(domainId: String? = nil, proxyUrl: String? = nil) async throws(Clerk.Failure) -> Clerk.ProxyCheck {
        try await self.contract.proxyChecks.create(ClerkContracts2.ProxyChecks.Request.Create(domainId: domainId, proxyUrl: proxyUrl))
    }
}
