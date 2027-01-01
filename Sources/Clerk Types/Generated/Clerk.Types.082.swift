public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Log: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var eventTime: Int64
        public var actor: String
        public var subject: String
        public var type: String
        public var traceId: String
        public var spanId: String
        public var eventContext: Clerk.LogContext
        public var actorType: String?
        public var impersonator: Clerk.Log.Impersonator?
        public var clientId: String?
        public var source: String?
        public var sessionId: String?
        public var parentSpanId: String?
        public var groupId: String?
        public var groupType: String?
        public var groupStartedAt: Int64?
        public var payload: JSON?

        @inline(never)
        public init(
            object: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            eventTime: Int64,
            actor: String,
            subject: String,
            type: String,
            traceId: String,
            spanId: String,
            eventContext: Clerk.LogContext,
            actorType: String? = nil,
            impersonator: Clerk.Log.Impersonator? = nil,
            clientId: String? = nil,
            source: String? = nil,
            sessionId: String? = nil,
            parentSpanId: String? = nil,
            groupId: String? = nil,
            groupType: String? = nil,
            groupStartedAt: Int64? = nil,
            payload: JSON? = nil
        ) {
            self.object = object
            self.id = id
            self.eventTime = eventTime
            self.actor = actor
            self.subject = subject
            self.type = type
            self.traceId = traceId
            self.spanId = spanId
            self.eventContext = eventContext
            self.actorType = actorType
            self.impersonator = impersonator
            self.clientId = clientId
            self.source = source
            self.sessionId = sessionId
            self.parentSpanId = parentSpanId
            self.groupId = groupId
            self.groupType = groupType
            self.groupStartedAt = groupStartedAt
            self.payload = payload
        }
    }
}

extension Clerk.Log {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Impersonator: Hashable, Sendable, JSON.Coded {
        public var userId: String?

        public init(userId: String? = nil) {
            self.userId = userId
        }
    }
}
