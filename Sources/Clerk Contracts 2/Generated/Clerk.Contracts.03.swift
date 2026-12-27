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
    public struct OrganizationDomains: OrganizationDomains.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ClerkContracts2.OrganizationDomains.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.OrganizationDomains
        }
    }
}

extension ClerkContracts2.OrganizationDomains: HTTP.Interface {}

extension ClerkContracts2.OrganizationDomains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organization_domains"
        HTTP.Query.form(ClerkContracts2.OrganizationDomains.Request.ListQuery.self)
    }
}

extension ClerkContracts2.OrganizationDomains {
    public enum Request {}
}

extension ClerkContracts2.OrganizationDomains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String?
        public var verified: ClerkContracts2.OrganizationDomains.Request.ListQuery.Verified?
        public var enrollmentMode: Clerk.Joined<String>?
        public var query: String?
        public var domains: [String]?
        public var orderBy: String?
        public var offset: Int64?
        public var limit: Int64?

        public init(
            organizationId: String? = nil,
            verified: ClerkContracts2.OrganizationDomains.Request.ListQuery.Verified? = nil,
            enrollmentMode: Clerk.Joined<String>? = nil,
            query: String? = nil,
            domains: [String]? = nil,
            orderBy: String? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil
        ) {
            self.organizationId = organizationId
            self.verified = verified
            self.enrollmentMode = enrollmentMode
            self.query = query
            self.domains = domains
            self.orderBy = orderBy
            self.offset = offset
            self.limit = limit
        }
    }
}

extension ClerkContracts2.OrganizationDomains.Request.ListQuery.Verified {
    public var description: String { rawValue }
}

extension ClerkContracts2.OrganizationDomains.Request.ListQuery {
    public enum Verified: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}
