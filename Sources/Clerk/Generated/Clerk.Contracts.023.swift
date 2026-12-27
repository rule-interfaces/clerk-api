import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.BlocklistIdentifiers {
    public struct Item: Sendable {
        package let contract: ClerkContracts.API
        package let identifierId: String
    }
}

extension Clerk.Path.BlocklistIdentifiers {
    public func callAsFunction(_ identifierId: String) -> Clerk.Path.BlocklistIdentifiers.Item { .init(contract: contract, identifierId: identifierId) }
}

extension Clerk.Path.BlocklistIdentifiers.Item {
    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.blocklistIdentifiers.delete(identifierId: self.identifierId) }
}
