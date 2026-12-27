import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct BlocklistIdentifiers: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var blocklistIdentifiers: Clerk.Path.BlocklistIdentifiers { .init(contract: contract) }
}

extension Clerk.Path.BlocklistIdentifiers {
    public func list() async throws(Clerk.Failure) -> Clerk.BlocklistIdentifiers { try await self.contract.blocklistIdentifiers.list() }

    public func create(identifier: String) async throws(Clerk.Failure) -> Clerk.BlocklistIdentifier {
        try await self.contract.blocklistIdentifiers.create(ClerkContracts1.BlocklistIdentifiers.Request.Create(identifier: identifier))
    }
}
