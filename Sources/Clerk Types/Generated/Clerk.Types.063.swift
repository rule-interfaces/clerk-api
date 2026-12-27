public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentTask: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.AgentTask.Object
        public var agentId: String
        public var agentTaskId: String
        public var taskId: String
        public var sessionRestricted: Bool
        public var sessionOrganizationId: String?
        public var url: String?

        public init(agentId: String, agentTaskId: String, taskId: String, sessionRestricted: Bool, sessionOrganizationId: String? = nil, url: String? = nil) {
            self.agentId = agentId
            self.agentTaskId = agentTaskId
            self.taskId = taskId
            self.sessionRestricted = sessionRestricted
            self.sessionOrganizationId = sessionOrganizationId
            self.url = url
            self.object = .agentTask
        }

        private init(object: Clerk.AgentTask.Object, agentId: String, agentTaskId: String, taskId: String, sessionRestricted: Bool, sessionOrganizationId: String?, url: String?) {
            self.object = object
            self.agentId = agentId
            self.agentTaskId = agentTaskId
            self.taskId = taskId
            self.sessionRestricted = sessionRestricted
            self.sessionOrganizationId = sessionOrganizationId
            self.url = url
        }
    }
}

extension Clerk.AgentTask.Object {
    public var description: String { rawValue }
}

extension Clerk.AgentTask {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentTask = "agent_task"
    }
}
