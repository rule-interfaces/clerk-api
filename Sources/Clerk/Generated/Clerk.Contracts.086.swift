public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.M2mTokens {
    public struct Verify: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.M2mTokens {
    public var verify: Clerk.Path.M2mTokens.Verify { .init(contract: contract) }
}

extension Clerk.Path.M2mTokens.Verify {
    public func create(token: String) async throws(Clerk.Failure) -> ClerkContracts2.M2mTokens.Verify.Reply.Create {
        try await self.contract.m2mTokens.verify.create(ClerkContracts2.M2mTokens.Verify.Request.Create(token: token))
    }
}
