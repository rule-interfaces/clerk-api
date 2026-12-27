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

extension ClerkContracts1.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Invitations: Invitations.Interface, Sendable {
        public protocol Interface {
            var bulk: ClerkContracts1.Organizations.Invitations.Bulk { get }
            var pending: ClerkContracts1.Organizations.Invitations.Pending { get }
            func list(organizationId: String, _ query: ClerkContracts1.Organizations.Invitations.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.OrganizationInvitations
            func create(organizationId: String, _ request: ClerkContracts1.Organizations.Invitations.Request.Create) async throws(Clerk.Failure) -> Clerk.OrganizationInvitation
            func get(organizationId: String, invitationId: String) async throws(Clerk.Failure) -> Clerk.OrganizationInvitation
            func revoke(organizationId: String, invitationId: String, _ request: ClerkContracts1.Organizations.Invitations.Request.Revoke) async throws(Clerk.Failure) -> Clerk.OrganizationInvitation
        }
    }
}

extension ClerkContracts1.Organizations.Invitations: HTTP.Interface {}

extension ClerkContracts1.Organizations.Invitations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organizations"
        \.organizationId
        "invitations"
        HTTP.Query.form(ClerkContracts1.Organizations.Invitations.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Organizations.Invitations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organizations"
        \.organizationId
        "invitations"
        HTTP.Body.json(ClerkContracts1.Organizations.Invitations.Request.Create.self)
    }
}

extension ClerkContracts1.Organizations.Invitations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v1/organizations/{}/invitations/pending")
        "v1/organizations"
        \.organizationId
        "invitations"
        \.invitationId
    }
}

extension ClerkContracts1.Organizations.Invitations.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organizations"
        \.organizationId
        "invitations"
        \.invitationId
        "revoke"
        HTTP.Body.json(ClerkContracts1.Organizations.Invitations.Request.Revoke.self)
    }
}

extension ClerkContracts1.Organizations.Invitations {
    public enum Request {}
}

extension ClerkContracts1.Organizations.Invitations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: ClerkContracts1.Organizations.Invitations.Request.ListQuery.Status?
        public var emailAddress: String?
        public var orderBy: String?
        public var limit: Int64?
        public var offset: Int64?

        public init(status: ClerkContracts1.Organizations.Invitations.Request.ListQuery.Status? = nil, emailAddress: String? = nil, orderBy: String? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.status = status
            self.emailAddress = emailAddress
            self.orderBy = orderBy
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ClerkContracts1.Organizations.Invitations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var role: String
        public var inviterUserId: String?
        public var publicMetadata: JSON?
        public var privateMetadata: JSON?
        public var redirectUrl: String?
        public var expiresInDays: Int64?
        public var notify: Bool?

        public init(
            emailAddress: String,
            role: String,
            inviterUserId: String? = nil,
            publicMetadata: JSON? = nil,
            privateMetadata: JSON? = nil,
            redirectUrl: String? = nil,
            expiresInDays: Int64? = nil,
            notify: Bool? = nil
        ) {
            self.emailAddress = emailAddress
            self.role = role
            self.inviterUserId = inviterUserId
            self.publicMetadata = publicMetadata
            self.privateMetadata = privateMetadata
            self.redirectUrl = redirectUrl
            self.expiresInDays = expiresInDays
            self.notify = notify
        }
    }
}

extension ClerkContracts1.Organizations.Invitations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var requestingUserId: String?

        public init(requestingUserId: String? = nil) {
            self.requestingUserId = requestingUserId
        }
    }
}

extension ClerkContracts1.Organizations.Invitations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ClerkContracts1.Organizations.Invitations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case accepted
        case revoked
        case expired
    }
}
