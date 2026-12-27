import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path {
    public struct TestingTokens: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path {
    public var testingTokens: Clerk.Path.TestingTokens { .init(contract: contract) }
}

extension Clerk.Path.TestingTokens {
    public func create() async throws(Clerk.Failure) -> Clerk.TestingToken { try await self.contract.testingTokens.create() }
}
