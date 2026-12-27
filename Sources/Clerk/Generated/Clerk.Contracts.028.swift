import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct Domains: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var domains: Clerk.Path.Domains { .init(contract: contract) }
}

extension Clerk.Path.Domains {
    public func list() async throws(Clerk.Failure) -> Clerk.Domains { try await self.contract.domains.list() }

    public func create(name: String, isSatellite: Bool, proxyUrl: String? = nil) async throws(Clerk.Failure) -> Clerk.Domain {
        try await self.contract.domains.create(ClerkContracts1.Domains.Request.Create(name: name, isSatellite: isSatellite, proxyUrl: proxyUrl))
    }
}
