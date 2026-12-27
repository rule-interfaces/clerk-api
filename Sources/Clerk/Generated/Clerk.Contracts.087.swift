import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct Client: Sendable {
        package let contract: ClerkContracts.API
        package let clientId: String
    }
}

extension Clerk.Path {
    public func client(_ clientId: String) -> Clerk.Path.Client { .init(contract: contract, clientId: clientId) }
}

extension Clerk.Path.Client {
    public func get() async throws(Clerk.Failure) -> Clerk.Client { try await self.contract.clients.get(clientId: self.clientId) }

    public func revoke() async throws(Clerk.Failure) -> Clerk.RevokedClient { try await self.contract.clients.revoke(clientId: self.clientId) }
}
