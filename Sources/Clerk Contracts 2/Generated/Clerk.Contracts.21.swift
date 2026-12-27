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

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WaitlistEntries: WaitlistEntries.Interface, Sendable {
        public protocol Interface {
            var bulk: ClerkContracts2.WaitlistEntries.Bulk { get }
            func list(_ query: ClerkContracts2.WaitlistEntries.Request.ListQuery) async throws(Clerk.Failure) -> ClerkContracts2.WaitlistEntries.Reply.List
            func create(_ request: ClerkContracts2.WaitlistEntries.Request.Create) async throws(Clerk.Failure) -> Clerk.WaitlistEntry
            func delete(waitlistEntryId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
            func invite(waitlistEntryId: String, _ request: ClerkContracts2.WaitlistEntries.Request.Invite) async throws(Clerk.Failure) -> Clerk.WaitlistEntry
            func reject(waitlistEntryId: String) async throws(Clerk.Failure) -> Clerk.WaitlistEntry
        }
    }
}

extension ClerkContracts2.WaitlistEntries: HTTP.Interface {}

extension ClerkContracts2.WaitlistEntries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/waitlist_entries"
        HTTP.Query.form(ClerkContracts2.WaitlistEntries.Request.ListQuery.self)
    }
}

extension ClerkContracts2.WaitlistEntries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/waitlist_entries"
        HTTP.Body.json(ClerkContracts2.WaitlistEntries.Request.Create.self)
    }
}

extension ClerkContracts2.WaitlistEntries.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/waitlist_entries"
        \.waitlistEntryId
    }
}

extension ClerkContracts2.WaitlistEntries.Invite: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/waitlist_entries"
        \.waitlistEntryId
        "invite"
        HTTP.Body.json(ClerkContracts2.WaitlistEntries.Request.Invite.self)
    }
}

extension ClerkContracts2.WaitlistEntries.Reject: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/waitlist_entries"
        \.waitlistEntryId
        "reject"
    }
}

extension ClerkContracts2.WaitlistEntries {
    public enum Request {}
}

extension ClerkContracts2.WaitlistEntries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var query: String?
        public var status: ClerkContracts2.WaitlistEntries.Request.ListQuery.Status?
        public var orderBy: String?

        public init(limit: Int64? = nil, offset: Int64? = nil, query: String? = nil, status: ClerkContracts2.WaitlistEntries.Request.ListQuery.Status? = nil, orderBy: String? = nil) {
            self.limit = limit
            self.offset = offset
            self.query = query
            self.status = status
            self.orderBy = orderBy
        }
    }
}

extension ClerkContracts2.WaitlistEntries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var notify: Bool?

        public init(emailAddress: String, notify: Bool? = nil) {
            self.emailAddress = emailAddress
            self.notify = notify
        }
    }
}

extension ClerkContracts2.WaitlistEntries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invite: Hashable, Sendable, JSON.Coded {
        public var ignoreExisting: Bool?

        public init(ignoreExisting: Bool? = nil) {
            self.ignoreExisting = ignoreExisting
        }
    }
}

extension ClerkContracts2.WaitlistEntries {
    public enum Reply {}
}

extension ClerkContracts2.WaitlistEntries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.WaitlistEntry]
        public var totalCount: Int64

        public init(data: [Clerk.WaitlistEntry], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension ClerkContracts2.WaitlistEntries.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ClerkContracts2.WaitlistEntries.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case invited
        case completed
        case rejected
    }
}
