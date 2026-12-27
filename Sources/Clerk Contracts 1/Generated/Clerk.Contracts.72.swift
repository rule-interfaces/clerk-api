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

extension ClerkContracts1.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Domains: Domains.Interface, Sendable {
        public protocol Interface {
            func list(organizationId: String, _ query: ClerkContracts1.Organizations.Domains.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.OrganizationDomains
            func create(organizationId: String, _ request: ClerkContracts1.Organizations.Domains.Request.Create) async throws(Clerk.Failure) -> Clerk.OrganizationDomain
            func update(organizationId: String, domainId: String, _ request: ClerkContracts1.Organizations.Domains.Request.Update) async throws(Clerk.Failure) -> Clerk.OrganizationDomain
            func delete(organizationId: String, domainId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
            func verifyOwnership(organizationId: String, domainId: String) async throws(Clerk.Failure) -> Clerk.OrganizationDomain
        }
    }
}

extension ClerkContracts1.Organizations.Domains: HTTP.Interface {}

extension ClerkContracts1.Organizations.Domains.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organizations"
        \.organizationId
        "domains"
        HTTP.Query.form(ClerkContracts1.Organizations.Domains.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Organizations.Domains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organizations"
        \.organizationId
        "domains"
        HTTP.Body.json(ClerkContracts1.Organizations.Domains.Request.Create.self)
    }
}

extension ClerkContracts1.Organizations.Domains.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/organizations"
        \.organizationId
        "domains"
        \.domainId
        HTTP.Body.json(ClerkContracts1.Organizations.Domains.Request.Update.self)
    }
}

extension ClerkContracts1.Organizations.Domains.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organizations"
        \.organizationId
        "domains"
        \.domainId
    }
}

extension ClerkContracts1.Organizations.Domains.VerifyOwnership: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organizations"
        \.organizationId
        "domains"
        \.domainId
        "verify_ownership"
    }
}

extension ClerkContracts1.Organizations.Domains {
    public enum Request {}
}

extension ClerkContracts1.Organizations.Domains.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var verified: String?
        public var enrollmentMode: String?
        public var limit: Int64?
        public var offset: Int64?

        public init(verified: String? = nil, enrollmentMode: String? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.verified = verified
            self.enrollmentMode = enrollmentMode
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ClerkContracts1.Organizations.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var enrollmentMode: String?
        public var verified: Bool?

        public init(name: String? = nil, enrollmentMode: String? = nil, verified: Bool? = nil) {
            self.name = name
            self.enrollmentMode = enrollmentMode
            self.verified = verified
        }
    }
}

extension ClerkContracts1.Organizations.Domains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enrollmentMode: String?
        public var verified: Bool?

        public init(enrollmentMode: String? = nil, verified: Bool? = nil) {
            self.enrollmentMode = enrollmentMode
            self.verified = verified
        }
    }
}
