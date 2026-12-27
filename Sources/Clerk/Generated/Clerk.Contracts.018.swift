public import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.Invitations {
    public struct Bulk: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Invitations {
    public var bulk: Clerk.Path.Invitations.Bulk { .init(contract: contract) }
}

extension Clerk.Path.Invitations.Bulk {
    public func create(_ request: [ClerkContracts1.Invitations.Bulk.Request.CreateBody]) async throws(Clerk.Failure) -> [Clerk.Invitation] { try await self.contract.invitations.bulk.create(request) }
}
