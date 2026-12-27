public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var schemas: ClerkContracts2.Logs.Schemas { get }
            var types: ClerkContracts2.Logs.Types { get }
            var groups: ClerkContracts2.Logs.Groups { get }
            func list(_ query: ClerkContracts2.Logs.Request.ListQuery) async throws(Clerk.Failure) -> ClerkContracts2.Logs.Reply.List
            func get(eventTimeAndId: String) async throws(Clerk.Failure) -> Clerk.LogWithPayload
        }
    }
}

extension ClerkContracts2.Logs: HTTP.Interface {}

extension ClerkContracts2.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/logs"
        HTTP.Query.form(ClerkContracts2.Logs.Request.ListQuery.self)
    }
}

extension ClerkContracts2.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/logs/schemas", "v1/logs/types")
        "v1/logs"
        \.eventTimeAndId
    }
}

extension ClerkContracts2.Logs {
    public enum Request {}
}

extension ClerkContracts2.Logs.Request {
    @Form(keys: .snake)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var startingAfter: String?
        public var endingBefore: String?
        public var subject: String?
        public var actor: String?
        public var userId: String?
        public var identifier: String?
        public var traceId: String?
        public var type: String?
        public var clientId: String?
        public var sessionId: String?
        public var impersonatorUserId: String?
        public var ipAddress: String?
        public var payloadFilter: [String: String]?
        public var payloadFields: String?
        public var filterMatch: ClerkContracts2.Logs.Request.ListQuery.FilterMatch?
        public var eventTimeAfter: Int64?
        public var eventTimeBefore: Int64?
        public var endUserFacingOnly: Bool?
        public var view: ClerkContracts2.Logs.Request.ListQuery.View?
        public var groupType: [String]?
        public var status: [String]?

        public init(
            limit: Int64? = nil,
            startingAfter: String? = nil,
            endingBefore: String? = nil,
            subject: String? = nil,
            actor: String? = nil,
            userId: String? = nil,
            identifier: String? = nil,
            traceId: String? = nil,
            type: String? = nil,
            clientId: String? = nil,
            sessionId: String? = nil,
            impersonatorUserId: String? = nil,
            ipAddress: String? = nil,
            payloadFilter: [String: String]? = nil,
            payloadFields: String? = nil,
            filterMatch: ClerkContracts2.Logs.Request.ListQuery.FilterMatch? = nil,
            eventTimeAfter: Int64? = nil,
            eventTimeBefore: Int64? = nil,
            endUserFacingOnly: Bool? = nil,
            view: ClerkContracts2.Logs.Request.ListQuery.View? = nil,
            groupType: [String]? = nil,
            status: [String]? = nil
        ) {
            self.limit = limit
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
            self.subject = subject
            self.actor = actor
            self.userId = userId
            self.identifier = identifier
            self.traceId = traceId
            self.type = type
            self.clientId = clientId
            self.sessionId = sessionId
            self.impersonatorUserId = impersonatorUserId
            self.ipAddress = ipAddress
            self.payloadFilter = payloadFilter
            self.payloadFields = payloadFields
            self.filterMatch = filterMatch
            self.eventTimeAfter = eventTimeAfter
            self.eventTimeBefore = eventTimeBefore
            self.endUserFacingOnly = endUserFacingOnly
            self.view = view
            self.groupType = groupType
            self.status = status
        }
    }
}

extension ClerkContracts2.Logs {
    public enum Reply {}
}

extension ClerkContracts2.Logs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [ClerkContracts2.Logs.Reply.List.Data]
        public var cursor: ClerkContracts2.Logs.Reply.List.Cursor?

        public init(data: [ClerkContracts2.Logs.Reply.List.Data], cursor: ClerkContracts2.Logs.Reply.List.Cursor? = nil) {
            self.data = data
            self.cursor = cursor
        }
    }
}

extension ClerkContracts2.Logs.Request.ListQuery.FilterMatch {
    public var description: String { rawValue }
}

extension ClerkContracts2.Logs.Request.ListQuery.View {
    public var description: String { rawValue }
}

extension ClerkContracts2.Logs.Request.ListQuery {
    public enum FilterMatch: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case all
        case any
    }
}

extension ClerkContracts2.Logs.Request.ListQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case flat
        case grouped
    }
}

extension ClerkContracts2.Logs.Reply.List.Data {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("log_group") { return .logGroup(try Clerk.LogGroup.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("log") { return .log(try Clerk.Log.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .log(let value): try Clerk.Log.coder.json(value)
                case .logGroup(let value): try Clerk.LogGroup.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension ClerkContracts2.Logs.Reply.List.Cursor.NextPageStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "true": .`true`
            case "false": .`false`
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`true`: "true"
        case .`false`: "false"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension ClerkContracts2.Logs.Reply.List.Cursor {
    public enum NextPageStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case unknown
        case other(String)
    }
}

extension ClerkContracts2.Logs.Reply.List {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case log(Clerk.Log)
        indirect case logGroup(Clerk.LogGroup)
        case other(JSON)
    }
}

extension ClerkContracts2.Logs.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cursor: Hashable, Sendable, JSON.Coded {
        public var startingAfter: String?
        public var endingBefore: String?
        public var hasNextPage: Bool?
        public var nextPageStatus: ClerkContracts2.Logs.Reply.List.Cursor.NextPageStatus?
        public var retentionLimitReached: Bool?
        public var retentionDays: Int64?
        public var retentionFloor: Int64?
        public var searchedFrom: Int64?
        public var searchedTo: Int64?

        public init(
            startingAfter: String? = nil,
            endingBefore: String? = nil,
            hasNextPage: Bool? = nil,
            nextPageStatus: ClerkContracts2.Logs.Reply.List.Cursor.NextPageStatus? = nil,
            retentionLimitReached: Bool? = nil,
            retentionDays: Int64? = nil,
            retentionFloor: Int64? = nil,
            searchedFrom: Int64? = nil,
            searchedTo: Int64? = nil
        ) {
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
            self.hasNextPage = hasNextPage
            self.nextPageStatus = nextPageStatus
            self.retentionLimitReached = retentionLimitReached
            self.retentionDays = retentionDays
            self.retentionFloor = retentionFloor
            self.searchedFrom = searchedFrom
            self.searchedTo = searchedTo
        }
    }
}
