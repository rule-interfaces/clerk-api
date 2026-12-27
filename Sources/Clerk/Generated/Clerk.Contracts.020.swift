import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct AllowlistIdentifiers: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var allowlistIdentifiers: Clerk.Path.AllowlistIdentifiers { .init(contract: contract) }
}

extension Clerk.Path.AllowlistIdentifiers {
    public func list(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> [Clerk.AllowlistIdentifier] {
        try await self.contract.allowlistIdentifiers.list(ClerkContracts1.AllowlistIdentifiers.Request.ListQuery(paginated: paginated, limit: limit, offset: offset))
    }

    public func create(identifier: String, notify: Bool? = nil) async throws(Clerk.Failure) -> Clerk.AllowlistIdentifier {
        try await self.contract.allowlistIdentifiers.create(ClerkContracts1.AllowlistIdentifiers.Request.Create(identifier: identifier, notify: notify))
    }
}
