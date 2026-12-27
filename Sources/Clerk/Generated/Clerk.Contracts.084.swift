public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.ApiKeys {
    public struct Verify: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.ApiKeys {
    public var verify: Clerk.Path.ApiKeys.Verify { .init(contract: contract) }
}

extension Clerk.Path.ApiKeys.Verify {
    public func create(secret: String) async throws(Clerk.Failure) -> ClerkContracts2.ApiKeys.Verify.Reply.Create {
        try await self.contract.apiKeys.verify.create(ClerkContracts2.ApiKeys.Verify.Request.Create(secret: secret))
    }
}
