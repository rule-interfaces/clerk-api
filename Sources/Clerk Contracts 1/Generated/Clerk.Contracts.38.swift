public import Clerk_Types
public import Coder
public import Email
import Email_Form
import Email_JSON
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
    public struct Invitations: Invitations.Interface, Sendable {
        public protocol Interface {
            var bulk: ClerkContracts1.Invitations.Bulk { get }
            func list(_ query: ClerkContracts1.Invitations.Request.ListQuery) async throws(Clerk.Failure) -> [Clerk.Invitation]
            func create(_ request: ClerkContracts1.Invitations.Request.Create) async throws(Clerk.Failure) -> Clerk.Invitation
            func delete(invitationId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
            func revoke(invitationId: String) async throws(Clerk.Failure) -> ClerkContracts1.Invitations.Reply.Revoke
        }
    }
}

extension ClerkContracts1.Invitations: HTTP.Interface {}

extension ClerkContracts1.Invitations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/invitations"
        HTTP.Query.form(ClerkContracts1.Invitations.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Invitations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invitations"
        HTTP.Body.json(ClerkContracts1.Invitations.Request.Create.self)
    }
}

extension ClerkContracts1.Invitations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/invitations"
        \.invitationId
    }
}

extension ClerkContracts1.Invitations.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invitations"
        \.invitationId
        "revoke"
    }
}

extension ClerkContracts1.Invitations {
    public enum Request {}
}

extension ClerkContracts1.Invitations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var status: ClerkContracts1.Invitations.Request.ListQuery.Status?
        public var query: String?
        public var emailAddress: [String]?
        public var orderBy: String?
        public var paginated: Bool?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            status: ClerkContracts1.Invitations.Request.ListQuery.Status? = nil,
            query: String? = nil,
            emailAddress: [String]? = nil,
            orderBy: String? = nil,
            paginated: Bool? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.status = status
            self.query = query
            self.emailAddress = emailAddress
            self.orderBy = orderBy
            self.paginated = paginated
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ClerkContracts1.Invitations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var publicMetadata: JSON?
        public var redirectUrl: String?
        public var notify: Bool?
        public var ignoreExisting: Bool?
        public var expiresInDays: Int64?
        public var templateSlug: ClerkContracts1.Invitations.Request.Create.TemplateSlug?

        public init(
            emailAddress: String,
            publicMetadata: JSON? = nil,
            redirectUrl: String? = nil,
            notify: Bool? = nil,
            ignoreExisting: Bool? = nil,
            expiresInDays: Int64? = nil,
            templateSlug: ClerkContracts1.Invitations.Request.Create.TemplateSlug? = nil
        ) {
            self.emailAddress = emailAddress
            self.publicMetadata = publicMetadata
            self.redirectUrl = redirectUrl
            self.notify = notify
            self.ignoreExisting = ignoreExisting
            self.expiresInDays = expiresInDays
            self.templateSlug = templateSlug
        }
    }
}

extension ClerkContracts1.Invitations {
    public enum Reply {}
}

extension ClerkContracts1.Invitations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts1.Invitations.Reply.Revoke.Object
        public var id: String
        public var emailAddress: Coder::Coder.Text<Email::Email.Address>
        public var publicMetadata: JSON
        public let status: ClerkContracts1.Invitations.Reply.Revoke.Status
        public var createdAt: Int64
        public var updatedAt: Int64
        public var revoked: Bool?
        public var url: String?
        public var expiresAt: Int64?

        public init(
            id: String,
            emailAddress: Coder::Coder.Text<Email::Email.Address>,
            publicMetadata: JSON,
            createdAt: Int64,
            updatedAt: Int64,
            revoked: Bool? = nil,
            url: String? = nil,
            expiresAt: Int64? = nil
        ) {
            self.id = id
            self.emailAddress = emailAddress
            self.publicMetadata = publicMetadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.revoked = revoked
            self.url = url
            self.expiresAt = expiresAt
            self.object = .invitation
            self.status = .revoked
        }

        private init(
            object: ClerkContracts1.Invitations.Reply.Revoke.Object,
            id: String,
            emailAddress: Coder::Coder.Text<Email::Email.Address>,
            publicMetadata: JSON,
            status: ClerkContracts1.Invitations.Reply.Revoke.Status,
            createdAt: Int64,
            updatedAt: Int64,
            revoked: Bool?,
            url: String?,
            expiresAt: Int64?
        ) {
            self.object = object
            self.id = id
            self.emailAddress = emailAddress
            self.publicMetadata = publicMetadata
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.revoked = revoked
            self.url = url
            self.expiresAt = expiresAt
        }
    }
}

extension ClerkContracts1.Invitations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ClerkContracts1.Invitations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case accepted
        case revoked
        case expired
    }
}

extension ClerkContracts1.Invitations.Request.Create.TemplateSlug {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "invitation": .invitation
            case "waitlist_invitation": .waitlistInvitation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .invitation: "invitation"
        case .waitlistInvitation: "waitlist_invitation"
        case .other(let value): value
        }
    }
}

extension ClerkContracts1.Invitations.Request.Create {
    public enum TemplateSlug: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invitation
        case waitlistInvitation
        case other(String)
    }
}

extension ClerkContracts1.Invitations.Reply.Revoke.Object {
    public var description: String { rawValue }
}

extension ClerkContracts1.Invitations.Reply.Revoke.Status {
    public var description: String { rawValue }
}

extension ClerkContracts1.Invitations.Reply.Revoke {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invitation
    }
}

extension ClerkContracts1.Invitations.Reply.Revoke {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case revoked
    }
}
