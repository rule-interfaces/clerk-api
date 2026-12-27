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

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var metadata: ClerkContracts1.Organizations.Metadata { get }
            var logo: ClerkContracts1.Organizations.Logo { get }
            var billing: ClerkContracts1.Organizations.Billing { get }
            var invitations: ClerkContracts1.Organizations.Invitations { get }
            var memberships: ClerkContracts1.Organizations.Memberships { get }
            var domains: ClerkContracts1.Organizations.Domains { get }
            func list(_ query: ClerkContracts1.Organizations.Request.ListQuery) async throws(Clerk.Failure) -> ClerkContracts1.Organizations.Reply.List
            func create(_ request: ClerkContracts1.Organizations.Request.Create) async throws(Clerk.Failure) -> Clerk.Organization
            func get(organizationId: String, _ query: ClerkContracts1.Organizations.Request.GetQuery) async throws(Clerk.Failure) -> Clerk.Organization
            func update(organizationId: String, _ request: ClerkContracts1.Organizations.Request.Update) async throws(Clerk.Failure) -> Clerk.Organization
            func delete(organizationId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts1.Organizations: HTTP.Interface {}

extension ClerkContracts1.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organizations"
        HTTP.Query.form(ClerkContracts1.Organizations.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Organizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organizations"
        HTTP.Body.json(ClerkContracts1.Organizations.Request.Create.self)
    }
}

extension ClerkContracts1.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organizations"
        \.organizationId
        HTTP.Query.form(ClerkContracts1.Organizations.Request.GetQuery.self)
    }
}

extension ClerkContracts1.Organizations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/organizations"
        \.organizationId
        HTTP.Body.json(ClerkContracts1.Organizations.Request.Update.self)
    }
}

extension ClerkContracts1.Organizations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organizations"
        \.organizationId
    }
}

extension ClerkContracts1.Organizations {
    public enum Request {}
}

extension ClerkContracts1.Organizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeMembersCount: Bool?
        public var includeMissingMemberWithElevatedPermissions: Bool?
        public var query: String?
        public var userId: [String]?
        public var organizationId: [String]?
        public var orderBy: String?
        public var metadata: [String]?
        public var limit: Int64?
        public var offset: Int64?
        public var pagination: ClerkContracts1.Organizations.Request.ListQuery.Pagination?
        public var startingAfter: String?

        public init(
            includeMembersCount: Bool? = nil,
            includeMissingMemberWithElevatedPermissions: Bool? = nil,
            query: String? = nil,
            userId: [String]? = nil,
            organizationId: [String]? = nil,
            orderBy: String? = nil,
            metadata: [String]? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil,
            pagination: ClerkContracts1.Organizations.Request.ListQuery.Pagination? = nil,
            startingAfter: String? = nil
        ) {
            self.includeMembersCount = includeMembersCount
            self.includeMissingMemberWithElevatedPermissions = includeMissingMemberWithElevatedPermissions
            self.query = query
            self.userId = userId
            self.organizationId = organizationId
            self.orderBy = orderBy
            self.metadata = metadata
            self.limit = limit
            self.offset = offset
            self.pagination = pagination
            self.startingAfter = startingAfter
        }
    }
}

extension ClerkContracts1.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var createdBy: String?
        public var privateMetadata: JSON?
        public var publicMetadata: JSON?
        public var slug: String?
        public var maxAllowedMemberships: Int64?
        public var createdAt: String?
        public var roleSetKey: String?

        public init(
            name: String,
            createdBy: String? = nil,
            privateMetadata: JSON? = nil,
            publicMetadata: JSON? = nil,
            slug: String? = nil,
            maxAllowedMemberships: Int64? = nil,
            createdAt: String? = nil,
            roleSetKey: String? = nil
        ) {
            self.name = name
            self.createdBy = createdBy
            self.privateMetadata = privateMetadata
            self.publicMetadata = publicMetadata
            self.slug = slug
            self.maxAllowedMemberships = maxAllowedMemberships
            self.createdAt = createdAt
            self.roleSetKey = roleSetKey
        }
    }
}

extension ClerkContracts1.Organizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeMembersCount: Bool?
        public var includeMissingMemberWithElevatedPermissions: Bool?

        public init(includeMembersCount: Bool? = nil, includeMissingMemberWithElevatedPermissions: Bool? = nil) {
            self.includeMembersCount = includeMembersCount
            self.includeMissingMemberWithElevatedPermissions = includeMissingMemberWithElevatedPermissions
        }
    }
}

extension ClerkContracts1.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var slug: String?
        public var maxAllowedMemberships: Int64?
        public var adminDeleteEnabled: Bool?
        public var selfServeSsoEnabled: Bool?
        public var selfServeDirectorySyncEnabled: Bool?
        public var createdAt: String?
        public var roleSetKey: String?
        public var reassignmentMappings: [String: String]?

        public init(
            name: String? = nil,
            slug: String? = nil,
            maxAllowedMemberships: Int64? = nil,
            adminDeleteEnabled: Bool? = nil,
            selfServeSsoEnabled: Bool? = nil,
            selfServeDirectorySyncEnabled: Bool? = nil,
            createdAt: String? = nil,
            roleSetKey: String? = nil,
            reassignmentMappings: [String: String]? = nil
        ) {
            self.name = name
            self.slug = slug
            self.maxAllowedMemberships = maxAllowedMemberships
            self.adminDeleteEnabled = adminDeleteEnabled
            self.selfServeSsoEnabled = selfServeSsoEnabled
            self.selfServeDirectorySyncEnabled = selfServeDirectorySyncEnabled
            self.createdAt = createdAt
            self.roleSetKey = roleSetKey
            self.reassignmentMappings = reassignmentMappings
        }
    }
}

extension ClerkContracts1.Organizations {
    public enum Reply {}
}

extension ClerkContracts1.Organizations.Reply {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case organizations(Clerk.Organizations)
        indirect case organizationsWithoutTotalCount(Clerk.OrganizationsWithoutTotalCount)
        indirect case organizationCursorPage(Clerk.OrganizationCursorPage)
        case other(JSON)
    }
}

extension ClerkContracts1.Organizations.Request.ListQuery.Pagination {
    public var description: String { rawValue }
}

extension ClerkContracts1.Organizations.Request.ListQuery {
    public enum Pagination: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case offset
        case cursor
    }
}

extension ClerkContracts1.Organizations.Reply.List {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Clerk.has(json, ["data", "total_count"]) { return .organizations(try Clerk.Organizations.coder.parse(json: json)) }
                if json.isObject && Clerk.has(json, ["data", "cursor"]) { return .organizationCursorPage(try Clerk.OrganizationCursorPage.coder.parse(json: json)) }
                if json.isObject && Clerk.has(json, ["data"]) { return .organizationsWithoutTotalCount(try Clerk.OrganizationsWithoutTotalCount.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organizations(let value): try Clerk.Organizations.coder.json(value)
                case .organizationsWithoutTotalCount(let value): try Clerk.OrganizationsWithoutTotalCount.coder.json(value)
                case .organizationCursorPage(let value): try Clerk.OrganizationCursorPage.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
