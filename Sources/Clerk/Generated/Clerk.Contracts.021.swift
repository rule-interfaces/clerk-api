import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path.AllowlistIdentifiers {
    public struct Item: Sendable {
        package let contract: ClerkContracts.API
        package let identifierId: String
    }
}

extension Clerk.Path.AllowlistIdentifiers {
    public func callAsFunction(_ identifierId: String) -> Clerk.Path.AllowlistIdentifiers.Item { .init(contract: contract, identifierId: identifierId) }
}

extension Clerk.Path.AllowlistIdentifiers.Item {
    public func delete() async throws(Clerk.Failure) -> Clerk.DeletedObject { try await self.contract.allowlistIdentifiers.delete(identifierId: self.identifierId) }
}
