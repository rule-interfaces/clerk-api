import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct Clients: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var clients: Clerk.Path.Clients { .init(contract: contract) }
}

extension Clerk.Path.Clients {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> [Clerk.Client] {
        try await self.contract.clients.list(ClerkContracts1.Clients.Request.ListQuery(paginated: paginated, limit: limit, offset: offset))
    }
}
