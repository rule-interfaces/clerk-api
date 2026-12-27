public import Clerk_Types
public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2.WaitlistEntries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(_ request: [ClerkContracts2.WaitlistEntries.Bulk.Request.CreateBody]) async throws(Clerk.Failure) -> [Clerk.WaitlistEntry]
        }
    }
}

extension ClerkContracts2.WaitlistEntries.Bulk: HTTP.Interface {}

extension ClerkContracts2.WaitlistEntries.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/waitlist_entries/bulk"
        HTTP.Body.json([ClerkContracts2.WaitlistEntries.Bulk.Request.CreateBody].self)
    }
}

extension ClerkContracts2.WaitlistEntries.Bulk {
    public enum Request {}
}

extension ClerkContracts2.WaitlistEntries.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        public var emailAddress: Coder::Coder.Text<Email::Email.Address>
        public var notify: Bool?

        public init(emailAddress: Coder::Coder.Text<Email::Email.Address>, notify: Bool? = nil) {
            self.emailAddress = emailAddress
            self.notify = notify
        }
    }
}
