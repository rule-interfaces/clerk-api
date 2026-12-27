public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2.Logs.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(groupId: String, _ query: ClerkContracts2.Logs.Groups.Events.Request.ListQuery) async throws(Clerk.Failure) -> ClerkContracts2.Logs.Groups.Events.Reply.List
        }
    }
}

extension ClerkContracts2.Logs.Groups.Events: HTTP.Interface {}

extension ClerkContracts2.Logs.Groups.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/logs/groups"
        \.groupId
        "events"
        HTTP.Query.form(ClerkContracts2.Logs.Groups.Events.Request.ListQuery.self)
    }
}

extension ClerkContracts2.Logs.Groups.Events {
    public enum Request {}
}

extension ClerkContracts2.Logs.Groups.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var startedAt: Int64?
        public var limit: Int64?
        public var startingAfter: String?

        public init(startedAt: Int64? = nil, limit: Int64? = nil, startingAfter: String? = nil) {
            self.startedAt = startedAt
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension ClerkContracts2.Logs.Groups.Events {
    public enum Reply {}
}

extension ClerkContracts2.Logs.Groups.Events.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [ClerkContracts2.Logs.Groups.Events.Reply.List.Data]
        public var cursor: ClerkContracts2.Logs.Groups.Events.Reply.List.Cursor?

        public init(data: [ClerkContracts2.Logs.Groups.Events.Reply.List.Data], cursor: ClerkContracts2.Logs.Groups.Events.Reply.List.Cursor? = nil) {
            self.data = data
            self.cursor = cursor
        }
    }
}

extension ClerkContracts2.Logs.Groups.Events.Reply.List.Data {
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

extension ClerkContracts2.Logs.Groups.Events.Reply.List.Cursor.NextPageStatus {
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

extension ClerkContracts2.Logs.Groups.Events.Reply.List.Cursor {
    public enum NextPageStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `true`
        case `false`
        case unknown
        case other(String)
    }
}

extension ClerkContracts2.Logs.Groups.Events.Reply.List {
    public enum Data: Hashable, Sendable, JSON.Coded {
        indirect case log(Clerk.Log)
        indirect case logGroup(Clerk.LogGroup)
        case other(JSON)
    }
}

extension ClerkContracts2.Logs.Groups.Events.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cursor: Hashable, Sendable, JSON.Coded {
        public var startingAfter: String?
        public var endingBefore: String?
        public var hasNextPage: Bool?
        public var nextPageStatus: ClerkContracts2.Logs.Groups.Events.Reply.List.Cursor.NextPageStatus?
        public var retentionLimitReached: Bool?
        public var retentionDays: Int64?
        public var retentionFloor: Int64?
        public var searchedFrom: Int64?
        public var searchedTo: Int64?

        public init(
            startingAfter: String? = nil,
            endingBefore: String? = nil,
            hasNextPage: Bool? = nil,
            nextPageStatus: ClerkContracts2.Logs.Groups.Events.Reply.List.Cursor.NextPageStatus? = nil,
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
