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
    public struct Memberships: Memberships.Interface, Sendable {
        public protocol Interface {
            var metadata: ClerkContracts1.Organizations.Memberships.Metadata { get }
            func list(organizationId: String, _ query: ClerkContracts1.Organizations.Memberships.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.OrganizationMemberships
            func create(organizationId: String, _ request: ClerkContracts1.Organizations.Memberships.Request.Create) async throws(Clerk.Failure) -> Clerk.OrganizationMembership
            func update(organizationId: String, userId: String, _ request: ClerkContracts1.Organizations.Memberships.Request.Update) async throws(Clerk.Failure) -> Clerk.OrganizationMembership
            func delete(organizationId: String, userId: String) async throws(Clerk.Failure) -> Clerk.OrganizationMembership
        }
    }
}

extension ClerkContracts1.Organizations.Memberships: HTTP.Interface {}

extension ClerkContracts1.Organizations.Memberships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/organizations"
        \.organizationId
        "memberships"
        HTTP.Query.form(ClerkContracts1.Organizations.Memberships.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Organizations.Memberships.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organizations"
        \.organizationId
        "memberships"
        HTTP.Body.json(ClerkContracts1.Organizations.Memberships.Request.Create.self)
    }
}

extension ClerkContracts1.Organizations.Memberships.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/organizations"
        \.organizationId
        "memberships"
        \.userId
        HTTP.Body.json(ClerkContracts1.Organizations.Memberships.Request.Update.self)
    }
}

extension ClerkContracts1.Organizations.Memberships.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organizations"
        \.organizationId
        "memberships"
        \.userId
    }
}

extension ClerkContracts1.Organizations.Memberships {
    public enum Request {}
}

extension ClerkContracts1.Organizations.Memberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var orderBy: String?
        public var userId: [String]?
        public var emailAddress: [String]?
        public var phoneNumber: [String]?
        public var username: [String]?
        public var web3Wallet: [String]?
        public var role: [String]?
        public var query: String?
        public var emailAddressQuery: String?
        public var phoneNumberQuery: String?
        public var usernameQuery: String?
        public var nameQuery: String?
        public var lastActiveAtBefore: Int64?
        public var lastActiveAtAfter: Int64?
        public var createdAtBefore: Int64?
        public var createdAtAfter: Int64?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            orderBy: String? = nil,
            userId: [String]? = nil,
            emailAddress: [String]? = nil,
            phoneNumber: [String]? = nil,
            username: [String]? = nil,
            web3Wallet: [String]? = nil,
            role: [String]? = nil,
            query: String? = nil,
            emailAddressQuery: String? = nil,
            phoneNumberQuery: String? = nil,
            usernameQuery: String? = nil,
            nameQuery: String? = nil,
            lastActiveAtBefore: Int64? = nil,
            lastActiveAtAfter: Int64? = nil,
            createdAtBefore: Int64? = nil,
            createdAtAfter: Int64? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.orderBy = orderBy
            self.userId = userId
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.username = username
            self.web3Wallet = web3Wallet
            self.role = role
            self.query = query
            self.emailAddressQuery = emailAddressQuery
            self.phoneNumberQuery = phoneNumberQuery
            self.usernameQuery = usernameQuery
            self.nameQuery = nameQuery
            self.lastActiveAtBefore = lastActiveAtBefore
            self.lastActiveAtAfter = lastActiveAtAfter
            self.createdAtBefore = createdAtBefore
            self.createdAtAfter = createdAtAfter
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ClerkContracts1.Organizations.Memberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var role: String
        public var publicMetadata: JSON?
        public var privateMetadata: JSON?

        public init(userId: String, role: String, publicMetadata: JSON? = nil, privateMetadata: JSON? = nil) {
            self.userId = userId
            self.role = role
            self.publicMetadata = publicMetadata
            self.privateMetadata = privateMetadata
        }
    }
}

extension ClerkContracts1.Organizations.Memberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var role: String

        public init(role: String) {
            self.role = role
        }
    }
}
