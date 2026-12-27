public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailAddresses: EmailAddresses.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ClerkContracts1.EmailAddresses.Request.Create) async throws(Clerk.Failure) -> Clerk.EmailAddress
            func get(emailAddressId: String) async throws(Clerk.Failure) -> Clerk.EmailAddress
            func update(emailAddressId: String, _ request: ClerkContracts1.EmailAddresses.Request.Update) async throws(Clerk.Failure) -> Clerk.EmailAddress
            func delete(emailAddressId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
            func prepareVerification(emailAddressId: String) async throws(Clerk.Failure) -> ClerkContracts1.EmailAddresses.Reply.PrepareVerification
            func attemptVerification(
                emailAddressId: String,
                _ request: ClerkContracts1.EmailAddresses.Request.AttemptVerification
            ) async throws(Clerk.Failure) -> ClerkContracts1.EmailAddresses.Reply.AttemptVerification
        }
    }
}

extension ClerkContracts1.EmailAddresses: HTTP.Interface {}

extension ClerkContracts1.EmailAddresses.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/email_addresses"
        HTTP.Body.json(ClerkContracts1.EmailAddresses.Request.Create.self)
    }
}

extension ClerkContracts1.EmailAddresses.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/email_addresses"
        \.emailAddressId
    }
}

extension ClerkContracts1.EmailAddresses.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/email_addresses"
        \.emailAddressId
        HTTP.Body.json(ClerkContracts1.EmailAddresses.Request.Update.self)
    }
}

extension ClerkContracts1.EmailAddresses.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/email_addresses"
        \.emailAddressId
    }
}

extension ClerkContracts1.EmailAddresses.PrepareVerification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/email_addresses"
        \.emailAddressId
        "prepare_verification"
    }
}

extension ClerkContracts1.EmailAddresses.AttemptVerification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/email_addresses"
        \.emailAddressId
        "attempt_verification"
        HTTP.Body.json(ClerkContracts1.EmailAddresses.Request.AttemptVerification.self)
    }
}

extension ClerkContracts1.EmailAddresses {
    public enum Request {}
}

extension ClerkContracts1.EmailAddresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var emailAddress: String
        public var verified: Bool?
        public var primary: Bool?
        public var notifyPrimaryEmailAddressChanged: Bool?

        public init(userId: String, emailAddress: String, verified: Bool? = nil, primary: Bool? = nil, notifyPrimaryEmailAddressChanged: Bool? = nil) {
            self.userId = userId
            self.emailAddress = emailAddress
            self.verified = verified
            self.primary = primary
            self.notifyPrimaryEmailAddressChanged = notifyPrimaryEmailAddressChanged
        }
    }
}

extension ClerkContracts1.EmailAddresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var verified: Bool?
        public var primary: Bool?
        public var notifyPrimaryEmailAddressChanged: Bool?

        public init(verified: Bool? = nil, primary: Bool? = nil, notifyPrimaryEmailAddressChanged: Bool? = nil) {
            self.verified = verified
            self.primary = primary
            self.notifyPrimaryEmailAddressChanged = notifyPrimaryEmailAddressChanged
        }
    }
}

extension ClerkContracts1.EmailAddresses.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttemptVerification: Hashable, Sendable, JSON.Coded {
        public var verificationId: String
        public var code: String
        public var honorLockout: Bool?

        public init(verificationId: String, code: String, honorLockout: Bool? = nil) {
            self.verificationId = verificationId
            self.code = code
            self.honorLockout = honorLockout
        }
    }
}

extension ClerkContracts1.EmailAddresses {
    public enum Reply {}
}

extension ClerkContracts1.EmailAddresses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrepareVerification: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var status: String?
        public var strategy: String?
        public var attempts: Int64?
        public var expireAt: Int64?
        public var channel: String?

        public init(object: String? = nil, id: String? = nil, status: String? = nil, strategy: String? = nil, attempts: Int64? = nil, expireAt: Int64? = nil, channel: String? = nil) {
            self.object = object
            self.id = id
            self.status = status
            self.strategy = strategy
            self.attempts = attempts
            self.expireAt = expireAt
            self.channel = channel
        }
    }
}

extension ClerkContracts1.EmailAddresses.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttemptVerification: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var id: String?
        public var status: String?
        public var strategy: String?
        public var attempts: Int64?
        public var expireAt: Int64?
        public var channel: String?

        public init(object: String? = nil, id: String? = nil, status: String? = nil, strategy: String? = nil, attempts: Int64? = nil, expireAt: Int64? = nil, channel: String? = nil) {
            self.object = object
            self.id = id
            self.status = status
            self.strategy = strategy
            self.attempts = attempts
            self.expireAt = expireAt
            self.channel = channel
        }
    }
}
