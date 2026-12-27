public import Clerk_Contracts_2
public import Clerk_Types
public import Coder
public import IETF_RFC_3986

extension Clerk.Path.Agents {
    public struct Tasks: Sendable {
        package let contract: ClerkContracts.API
    }
}

extension Clerk.Path.Agents {
    public var tasks: Clerk.Path.Agents.Tasks { .init(contract: contract) }
}

extension Clerk.Path.Agents.Tasks {
    public func create(
        onBehalfOf: ClerkContracts2.Agents.Tasks.Request.Create.OnBehalfOf,
        agentName: String,
        taskDescription: String,
        redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        sessionMaxDurationInSeconds: Int64? = nil,
        sessionRestricted: Bool? = nil,
        sessionOrganizationId: String? = nil
    ) async throws(Clerk.Failure) -> Clerk.AgentTask {
        try await self.contract.agents.tasks.create(
            ClerkContracts2.Agents.Tasks.Request.Create(
                onBehalfOf: onBehalfOf,
                agentName: agentName,
                taskDescription: taskDescription,
                redirectUrl: redirectUrl,
                sessionMaxDurationInSeconds: sessionMaxDurationInSeconds,
                sessionRestricted: sessionRestricted,
                sessionOrganizationId: sessionOrganizationId
            )
        )
    }
}
