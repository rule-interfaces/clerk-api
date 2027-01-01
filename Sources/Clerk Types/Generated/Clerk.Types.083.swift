public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogGroup: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.LogGroup.Object
        public var groupId: String
        public var groupType: String
        public var startedAt: Int64
        public var eventCount: Int64
        public var subject: String
        public var events: [Clerk.Log]
        public var hasMoreEvents: Bool
        public var matchedEventCount: Int64?
        public var status: String?
        public var statusLabel: String?
        public var firstEvent: Clerk.LogGroup.FirstEvent?
        public var eventsCursor: String?

        @inline(never)
        public init(
            groupId: String,
            groupType: String,
            startedAt: Int64,
            eventCount: Int64,
            subject: String,
            events: [Clerk.Log],
            hasMoreEvents: Bool,
            matchedEventCount: Int64? = nil,
            status: String? = nil,
            statusLabel: String? = nil,
            firstEvent: Clerk.LogGroup.FirstEvent? = nil,
            eventsCursor: String? = nil
        ) {
            self.groupId = groupId
            self.groupType = groupType
            self.startedAt = startedAt
            self.eventCount = eventCount
            self.subject = subject
            self.events = events
            self.hasMoreEvents = hasMoreEvents
            self.matchedEventCount = matchedEventCount
            self.status = status
            self.statusLabel = statusLabel
            self.firstEvent = firstEvent
            self.eventsCursor = eventsCursor
            self.object = .logGroup
        }

        private init(
            object: Clerk.LogGroup.Object,
            groupId: String,
            groupType: String,
            startedAt: Int64,
            eventCount: Int64,
            subject: String,
            events: [Clerk.Log],
            hasMoreEvents: Bool,
            matchedEventCount: Int64?,
            status: String?,
            statusLabel: String?,
            firstEvent: Clerk.LogGroup.FirstEvent?,
            eventsCursor: String?
        ) {
            self.object = object
            self.groupId = groupId
            self.groupType = groupType
            self.startedAt = startedAt
            self.eventCount = eventCount
            self.subject = subject
            self.events = events
            self.hasMoreEvents = hasMoreEvents
            self.matchedEventCount = matchedEventCount
            self.status = status
            self.statusLabel = statusLabel
            self.firstEvent = firstEvent
            self.eventsCursor = eventsCursor
        }
    }
}

extension Clerk.LogGroup.Object {
    public var description: String { rawValue }
}

extension Clerk.LogGroup.FirstEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Impersonator: Hashable, Sendable, JSON.Coded {
        public var userId: String?

        public init(userId: String? = nil) {
            self.userId = userId
        }
    }
}

extension Clerk.LogGroup {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logGroup = "log_group"
    }
}

extension Clerk.LogGroup {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FirstEvent: Hashable, Sendable, JSON.Coded {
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
        public var impersonator: Clerk.LogGroup.FirstEvent.Impersonator?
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
            impersonator: Clerk.LogGroup.FirstEvent.Impersonator? = nil,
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
