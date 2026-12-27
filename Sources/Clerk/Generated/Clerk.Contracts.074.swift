import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Logs {
    public struct Schemas: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Logs {
    public var schemas: Clerk.Path.Logs.Schemas { .init(contract: contract) }
}

extension Clerk.Path.Logs.Schemas {
    public func get(type: String) async throws(Clerk.Failure) -> Clerk.LogSchema { try await self.contract.logs.schemas.get(ClerkContracts2.Logs.Schemas.Request.GetQuery(type: type)) }
}
