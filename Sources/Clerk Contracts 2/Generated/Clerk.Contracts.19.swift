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

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrganizationMemberships: OrganizationMemberships.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ClerkContracts2.OrganizationMemberships.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.OrganizationMemberships
        }
    }
}

extension ClerkContracts2.OrganizationMemberships: HTTP.Interface {}

extension ClerkContracts2.OrganizationMemberships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization_memberships"
        HTTP.Query.form(ClerkContracts2.OrganizationMemberships.Request.ListQuery.self)
    }
}

extension ClerkContracts2.OrganizationMemberships {
    public enum Request {}
}

extension ClerkContracts2.OrganizationMemberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var orderBy: String?
        public var limit: Int64?
        public var offset: Int64?

        public init(orderBy: String? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.orderBy = orderBy
            self.limit = limit
            self.offset = offset
        }
    }
}
