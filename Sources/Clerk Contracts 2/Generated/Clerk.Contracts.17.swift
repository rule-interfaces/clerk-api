public import Clerk_Types
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension ClerkContracts2.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tasks: Tasks.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ClerkContracts2.Agents.Tasks.Request.Create) async throws(Clerk.Failure) -> Clerk.AgentTask
            func revoke(agentTaskId: String) async throws(Clerk.Failure) -> Clerk.AgentTask
        }
    }
}

extension ClerkContracts2.Agents.Tasks: HTTP.Interface {}

extension ClerkContracts2.Agents.Tasks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/tasks"
        HTTP.Body.json(ClerkContracts2.Agents.Tasks.Request.Create.self)
    }
}

extension ClerkContracts2.Agents.Tasks.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/agents/tasks"
        \.agentTaskId
        "revoke"
    }
}

extension ClerkContracts2.Agents.Tasks {
    public enum Request {}
}

extension ClerkContracts2.Agents.Tasks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var onBehalfOf: ClerkContracts2.Agents.Tasks.Request.Create.OnBehalfOf
        public let permissions: ClerkContracts2.Agents.Tasks.Request.Create.Permissions
        public var agentName: String
        public var taskDescription: String
        public var redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var sessionMaxDurationInSeconds: Int64?
        public var sessionRestricted: Bool?
        public var sessionOrganizationId: String?

        public init(
            onBehalfOf: ClerkContracts2.Agents.Tasks.Request.Create.OnBehalfOf,
            agentName: String,
            taskDescription: String,
            redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            sessionMaxDurationInSeconds: Int64? = nil,
            sessionRestricted: Bool? = nil,
            sessionOrganizationId: String? = nil
        ) {
            self.onBehalfOf = onBehalfOf
            self.agentName = agentName
            self.taskDescription = taskDescription
            self.redirectUrl = redirectUrl
            self.sessionMaxDurationInSeconds = sessionMaxDurationInSeconds
            self.sessionRestricted = sessionRestricted
            self.sessionOrganizationId = sessionOrganizationId
            self.permissions = .empty
        }

        private init(
            onBehalfOf: ClerkContracts2.Agents.Tasks.Request.Create.OnBehalfOf,
            permissions: ClerkContracts2.Agents.Tasks.Request.Create.Permissions,
            agentName: String,
            taskDescription: String,
            redirectUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            sessionMaxDurationInSeconds: Int64?,
            sessionRestricted: Bool?,
            sessionOrganizationId: String?
        ) {
            self.onBehalfOf = onBehalfOf
            self.permissions = permissions
            self.agentName = agentName
            self.taskDescription = taskDescription
            self.redirectUrl = redirectUrl
            self.sessionMaxDurationInSeconds = sessionMaxDurationInSeconds
            self.sessionRestricted = sessionRestricted
            self.sessionOrganizationId = sessionOrganizationId
        }
    }
}

extension ClerkContracts2.Agents.Tasks.Request.Create.Permissions {
    public var description: String { rawValue }
}

extension ClerkContracts2.Agents.Tasks.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OnBehalfOf: Hashable, Sendable, JSON.Coded {
        public var userId: String?
        public var identifier: String?

        public init(userId: String? = nil, identifier: String? = nil) {
            self.userId = userId
            self.identifier = identifier
        }
    }
}

extension ClerkContracts2.Agents.Tasks.Request.Create {
    public enum Permissions: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case empty = "*"
    }
}
