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

extension ClerkContracts2.Directories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var members: ClerkContracts2.Directories.Groups.Members { get }
            func list(directoryId: String, _ query: ClerkContracts2.Directories.Groups.Request.ListQuery) async throws(Clerk.Failure) -> ClerkContracts2.Directories.Groups.Reply.List
            func get(directoryId: String, groupId: String) async throws(Clerk.Failure) -> Clerk.DirectoryGroup
        }
    }
}

extension ClerkContracts2.Directories.Groups: HTTP.Interface {}

extension ClerkContracts2.Directories.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/directories"
        \.directoryId
        "groups"
        HTTP.Query.form(ClerkContracts2.Directories.Groups.Request.ListQuery.self)
    }
}

extension ClerkContracts2.Directories.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/directories"
        \.directoryId
        "groups"
        \.groupId
    }
}

extension ClerkContracts2.Directories.Groups {
    public enum Request {}
}

extension ClerkContracts2.Directories.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var startingAfter: String?
        public var endingBefore: String?

        public init(limit: Int64? = nil, startingAfter: String? = nil, endingBefore: String? = nil) {
            self.limit = limit
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
        }
    }
}

extension ClerkContracts2.Directories.Groups {
    public enum Reply {}
}

extension ClerkContracts2.Directories.Groups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.DirectoryGroup]
        public var cursor: ClerkContracts2.Directories.Groups.Reply.List.Cursor

        public init(data: [Clerk.DirectoryGroup], cursor: ClerkContracts2.Directories.Groups.Reply.List.Cursor) {
            self.data = data
            self.cursor = cursor
        }
    }
}

extension ClerkContracts2.Directories.Groups.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cursor: Hashable, Sendable, JSON.Coded {
        public var hasNextPage: Bool
        public var startingAfter: String?
        public var endingBefore: String?

        public init(hasNextPage: Bool, startingAfter: String? = nil, endingBefore: String? = nil) {
            self.hasNextPage = hasNextPage
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
        }
    }
}
