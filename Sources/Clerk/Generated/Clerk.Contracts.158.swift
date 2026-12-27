public import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.EnterpriseConnection {
    public struct TestRuns: Sendable {
        package let contract: ClerkContracts.API
        package let enterpriseConnectionId: String
    }
}

extension Clerk.Path.EnterpriseConnection {
    public var testRuns: Clerk.Path.EnterpriseConnection.TestRuns { .init(contract: contract, enterpriseConnectionId: enterpriseConnectionId) }
}

extension Clerk.Path.EnterpriseConnection.TestRuns {
    public func list(
        status: [ClerkContracts2.EnterpriseConnections.TestRuns.Request.ListQuery.Status]? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Clerk.Failure) -> Clerk.EnterpriseConnectionTestRuns {
        try await self.contract.enterpriseConnections.testRuns.list(
            enterpriseConnectionId: self.enterpriseConnectionId,
            ClerkContracts2.EnterpriseConnections.TestRuns.Request.ListQuery(status: status, limit: limit, offset: offset)
        )
    }

    public func create() async throws(Clerk.Failure) -> Clerk.EnterpriseConnectionTestRunResponse {
        try await self.contract.enterpriseConnections.testRuns.create(enterpriseConnectionId: self.enterpriseConnectionId)
    }
}
