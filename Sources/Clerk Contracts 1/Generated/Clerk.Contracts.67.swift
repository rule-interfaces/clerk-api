public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Organizations.Invitations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(organizationId: String, _ request: [ClerkContracts1.Organizations.Invitations.Bulk.Request.CreateBody]) async throws(Clerk.Failure) -> Clerk.OrganizationInvitations
        }
    }
}

extension ClerkContracts1.Organizations.Invitations.Bulk: HTTP.Interface {}

extension ClerkContracts1.Organizations.Invitations.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/organizations"
        \.organizationId
        "invitations/bulk"
        HTTP.Body.json([ClerkContracts1.Organizations.Invitations.Bulk.Request.CreateBody].self)
    }
}

extension ClerkContracts1.Organizations.Invitations.Bulk {
    public enum Request {}
}

extension ClerkContracts1.Organizations.Invitations.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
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
