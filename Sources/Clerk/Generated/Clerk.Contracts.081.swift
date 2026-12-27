import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct SigningKeys: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var signingKeys: Clerk.Path.SigningKeys { .init(contract: contract) }
}

extension Clerk.Path.SigningKeys {
    public func list(limit: Int64? = nil, offset: Int64? = nil) async throws(Clerk.Failure) -> Clerk.SigningKeys {
        try await self.contract.signingKeys.list(ClerkContracts2.SigningKeys.Request.ListQuery(limit: limit, offset: offset))
    }
}
