import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Clients {
    public struct Verify: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Clients {
    public var verify: Clerk.Path.Clients.Verify { .init(contract: contract) }
}

extension Clerk.Path.Clients.Verify {
    public func create(token: String) async throws(Clerk.Failure) -> Clerk.Client { try await self.contract.clients.verify.create(ClerkContracts1.Clients.Verify.Request.Create(token: token)) }
}
