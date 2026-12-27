import Clerk_Contracts_2
public import Clerk_Types

extension Clerk.Path.Agents {
    public struct AgentTask: Sendable {
        package let contract: ClerkContracts.API
        package let agentTaskId: String
    }
}

extension Clerk.Path.Agents {
    public func agentTask(_ agentTaskId: String) -> Clerk.Path.Agents.AgentTask { .init(contract: contract, agentTaskId: agentTaskId) }
}

extension Clerk.Path.Agents.AgentTask {
    public func revoke() async throws(Clerk.Failure) -> Clerk.AgentTask { try await self.contract.agents.tasks.revoke(agentTaskId: self.agentTaskId) }
}
