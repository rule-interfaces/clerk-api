import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Logs {
    public struct Types: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Logs {
    public var types: Clerk.Path.Logs.Types { .init(contract: contract) }
}

extension Clerk.Path.Logs.Types {
    public func list() async throws(Clerk.Failure) -> Clerk.LogSchemaList { try await self.contract.logs.types.list() }
}
