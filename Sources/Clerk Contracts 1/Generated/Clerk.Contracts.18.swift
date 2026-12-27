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
    public struct OrganizationMemberships: OrganizationMemberships.Interface, Sendable {
        public protocol Interface {
            func list(userId: String, _ query: ClerkContracts1.Users.OrganizationMemberships.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.OrganizationMemberships
        }
    }
}

extension ClerkContracts1.Users.OrganizationMemberships: HTTP.Interface {}

extension ClerkContracts1.Users.OrganizationMemberships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "organization_memberships"
        HTTP.Query.form(ClerkContracts1.Users.OrganizationMemberships.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Users.OrganizationMemberships {
    public enum Request {}
}

extension ClerkContracts1.Users.OrganizationMemberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}
