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

extension ClerkContracts2.Directories.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                directoryId: String,
                groupId: String,
                _ query: ClerkContracts2.Directories.Groups.Members.Request.ListQuery
            ) async throws(Clerk.Failure) -> ClerkContracts2.Directories.Groups.Members.Reply.List
        }
    }
}

extension ClerkContracts2.Directories.Groups.Members: HTTP.Interface {}

extension ClerkContracts2.Directories.Groups.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/directories"
        \.directoryId
        "groups"
        \.groupId
        "members"
        HTTP.Query.form(ClerkContracts2.Directories.Groups.Members.Request.ListQuery.self)
    }
}

extension ClerkContracts2.Directories.Groups.Members {
    public enum Request {}
}

extension ClerkContracts2.Directories.Groups.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var startingAfter: String?

        public init(limit: Int64? = nil, startingAfter: String? = nil) {
            self.limit = limit
            self.startingAfter = startingAfter
        }
    }
}

extension ClerkContracts2.Directories.Groups.Members {
    public enum Reply {}
}

extension ClerkContracts2.Directories.Groups.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.DirectoryGroupMember]
        public var cursor: ClerkContracts2.Directories.Groups.Members.Reply.List.Cursor

        public init(data: [Clerk.DirectoryGroupMember], cursor: ClerkContracts2.Directories.Groups.Members.Reply.List.Cursor) {
            self.data = data
            self.cursor = cursor
        }
    }
}

extension ClerkContracts2.Directories.Groups.Members.Reply.List {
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
