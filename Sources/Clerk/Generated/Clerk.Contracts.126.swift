import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct Domain: Sendable {
        package let contract: ClerkContracts.API
        package let domainId: String
    }
}

extension Clerk.Path {
    public func domain(_ domainId: String) -> Clerk.Path.Domain { .init(contract: contract, domainId: domainId) }
}

extension Clerk.Path.Domain {
    public func update(name: String? = nil, proxyUrl: String? = nil, isSecondary: Bool? = nil) async throws(Clerk.Failure) -> Clerk.Domain {
        try await self.contract.domains.update(domainId: self.domainId, ClerkContracts1.Domains.Request.Update(name: name, proxyUrl: proxyUrl, isSecondary: isSecondary))
    }

    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.domains.delete(domainId: self.domainId) }
}
