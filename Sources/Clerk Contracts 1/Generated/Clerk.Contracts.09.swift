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
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(_ query: ClerkContracts1.Users.Count.Request.GetQuery) async throws(Clerk.Failure) -> Clerk.TotalCount
        }
    }
}

extension ClerkContracts1.Users.Count: HTTP.Interface {}

extension ClerkContracts1.Users.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users/count"
        HTTP.Query.form(ClerkContracts1.Users.Count.Request.GetQuery.self)
    }
}

extension ClerkContracts1.Users.Count {
    public enum Request {}
}

extension ClerkContracts1.Users.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var emailAddress: [String]?
        public var phoneNumber: [String]?
        public var externalId: [String]?
        public var username: [String]?
        public var web3Wallet: [String]?
        public var userId: [String]?
        public var organizationId: [String]?
        public var query: String?
        public var emailAddressQuery: String?
        public var phoneNumberQuery: String?
        public var usernameQuery: String?
        public var nameQuery: String?
        public var banned: Bool?
        public var lastActiveAtBefore: Int64?
        public var lastActiveAtAfter: Int64?
        public var lastActiveAtSince: Int64?
        public var createdAtBefore: Int64?
        public var createdAtAfter: Int64?
        public var lastSignInAtBefore: Int64?
        public var lastSignInAtAfter: Int64?
        public var provider: String?
        public var providerUserId: [String]?

        public init(
            emailAddress: [String]? = nil,
            phoneNumber: [String]? = nil,
            externalId: [String]? = nil,
            username: [String]? = nil,
            web3Wallet: [String]? = nil,
            userId: [String]? = nil,
            organizationId: [String]? = nil,
            query: String? = nil,
            emailAddressQuery: String? = nil,
            phoneNumberQuery: String? = nil,
            usernameQuery: String? = nil,
            nameQuery: String? = nil,
            banned: Bool? = nil,
            lastActiveAtBefore: Int64? = nil,
            lastActiveAtAfter: Int64? = nil,
            lastActiveAtSince: Int64? = nil,
            createdAtBefore: Int64? = nil,
            createdAtAfter: Int64? = nil,
            lastSignInAtBefore: Int64? = nil,
            lastSignInAtAfter: Int64? = nil,
            provider: String? = nil,
            providerUserId: [String]? = nil
        ) {
            self.emailAddress = emailAddress
            self.phoneNumber = phoneNumber
            self.externalId = externalId
            self.username = username
            self.web3Wallet = web3Wallet
            self.userId = userId
            self.organizationId = organizationId
            self.query = query
            self.emailAddressQuery = emailAddressQuery
            self.phoneNumberQuery = phoneNumberQuery
            self.usernameQuery = usernameQuery
            self.nameQuery = nameQuery
            self.banned = banned
            self.lastActiveAtBefore = lastActiveAtBefore
            self.lastActiveAtAfter = lastActiveAtAfter
            self.lastActiveAtSince = lastActiveAtSince
            self.createdAtBefore = createdAtBefore
            self.createdAtAfter = createdAtAfter
            self.lastSignInAtBefore = lastSignInAtBefore
            self.lastSignInAtAfter = lastSignInAtAfter
            self.provider = provider
            self.providerUserId = providerUserId
        }
    }
}
