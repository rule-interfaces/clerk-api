public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrganizationInvitations: OrganizationInvitations.Interface, Sendable {
        public protocol Interface {
            func list(userId: String, _ query: ClerkContracts1.Users.OrganizationInvitations.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.OrganizationInvitationsWithPublicOrganizationData
        }
    }
}

extension ClerkContracts1.Users.OrganizationInvitations: HTTP.Interface {}

extension ClerkContracts1.Users.OrganizationInvitations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "organization_invitations"
        HTTP.Query.form(ClerkContracts1.Users.OrganizationInvitations.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Users.OrganizationInvitations {
    public enum Request {}
}

extension ClerkContracts1.Users.OrganizationInvitations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var status: ClerkContracts1.Users.OrganizationInvitations.Request.ListQuery.Status?

        public init(limit: Int64? = nil, offset: Int64? = nil, status: ClerkContracts1.Users.OrganizationInvitations.Request.ListQuery.Status? = nil) {
            self.limit = limit
            self.offset = offset
            self.status = status
        }
    }
}

extension ClerkContracts1.Users.OrganizationInvitations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ClerkContracts1.Users.OrganizationInvitations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case accepted
        case revoked
        case expired
    }
}
