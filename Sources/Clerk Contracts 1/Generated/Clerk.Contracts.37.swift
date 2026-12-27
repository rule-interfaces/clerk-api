public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Invitations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(_ request: [ClerkContracts1.Invitations.Bulk.Request.CreateBody]) async throws(Clerk.Failure) -> [Clerk.Invitation]
        }
    }
}

extension ClerkContracts1.Invitations.Bulk: HTTP.Interface {}

extension ClerkContracts1.Invitations.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/invitations/bulk"
        HTTP.Body.json([ClerkContracts1.Invitations.Bulk.Request.CreateBody].self)
    }
}

extension ClerkContracts1.Invitations.Bulk {
    public enum Request {}
}

extension ClerkContracts1.Invitations.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        public var emailAddress: String
        public var publicMetadata: JSON?
        public var redirectUrl: String?
        public var notify: Bool?
        public var ignoreExisting: Bool?
        public var expiresInDays: Int64?
        public var templateSlug: ClerkContracts1.Invitations.Bulk.Request.CreateBody.TemplateSlug?

        public init(
            emailAddress: String,
            publicMetadata: JSON? = nil,
            redirectUrl: String? = nil,
            notify: Bool? = nil,
            ignoreExisting: Bool? = nil,
            expiresInDays: Int64? = nil,
            templateSlug: ClerkContracts1.Invitations.Bulk.Request.CreateBody.TemplateSlug? = nil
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

extension ClerkContracts1.Invitations.Bulk.Request.CreateBody.TemplateSlug {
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

extension ClerkContracts1.Invitations.Bulk.Request.CreateBody {
    public enum TemplateSlug: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case invitation
        case waitlistInvitation
        case other(String)
    }
}
