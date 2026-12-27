import Clerk_Contracts_1
public import Clerk_Types

extension Clerk.Path {
    public struct Jwks: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var jwks: Clerk.Path.Jwks { .init(contract: contract) }
}

extension Clerk.Path.Jwks {
    public func get() async throws(Clerk.Failure) -> Clerk.JWKS { try await self.contract.jwks.get() }
}
