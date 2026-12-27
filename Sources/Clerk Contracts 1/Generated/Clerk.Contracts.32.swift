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
    public struct PhoneNumbers: PhoneNumbers.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ClerkContracts1.PhoneNumbers.Request.Create) async throws(Clerk.Failure) -> Clerk.PhoneNumber
            func get(phoneNumberId: String) async throws(Clerk.Failure) -> Clerk.PhoneNumber
            func update(phoneNumberId: String, _ request: ClerkContracts1.PhoneNumbers.Request.Update) async throws(Clerk.Failure) -> Clerk.PhoneNumber
            func delete(phoneNumberId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
            func prepareVerification(phoneNumberId: String) async throws(Clerk.Failure) -> ClerkContracts1.PhoneNumbers.Reply.PrepareVerification
            func attemptVerification(
                phoneNumberId: String,
                _ request: ClerkContracts1.PhoneNumbers.Request.AttemptVerification
            ) async throws(Clerk.Failure) -> ClerkContracts1.PhoneNumbers.Reply.AttemptVerification
        }
    }
}

extension ClerkContracts1.PhoneNumbers: HTTP.Interface {}

extension ClerkContracts1.PhoneNumbers.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/phone_numbers"
        HTTP.Body.json(ClerkContracts1.PhoneNumbers.Request.Create.self)
    }
}

extension ClerkContracts1.PhoneNumbers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/phone_numbers"
        \.phoneNumberId
    }
}

extension ClerkContracts1.PhoneNumbers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/phone_numbers"
        \.phoneNumberId
        HTTP.Body.json(ClerkContracts1.PhoneNumbers.Request.Update.self)
    }
}

extension ClerkContracts1.PhoneNumbers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/phone_numbers"
        \.phoneNumberId
    }
}

extension ClerkContracts1.PhoneNumbers.PrepareVerification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/phone_numbers"
        \.phoneNumberId
        "prepare_verification"
    }
}

extension ClerkContracts1.PhoneNumbers.AttemptVerification: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/phone_numbers"
        \.phoneNumberId
        "attempt_verification"
        HTTP.Body.json(ClerkContracts1.PhoneNumbers.Request.AttemptVerification.self)
    }
}

extension ClerkContracts1.PhoneNumbers {
    public enum Request {}
}

extension ClerkContracts1.PhoneNumbers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var phoneNumber: String
        public var verified: Bool?
        public var primary: Bool?
        public var reservedForSecondFactor: Bool?

        public init(userId: String, phoneNumber: String, verified: Bool? = nil, primary: Bool? = nil, reservedForSecondFactor: Bool? = nil) {
            self.userId = userId
            self.phoneNumber = phoneNumber
            self.verified = verified
            self.primary = primary
            self.reservedForSecondFactor = reservedForSecondFactor
        }
    }
}

extension ClerkContracts1.PhoneNumbers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var verified: Bool?
        public var primary: Bool?
        public var reservedForSecondFactor: Bool?

        public init(verified: Bool? = nil, primary: Bool? = nil, reservedForSecondFactor: Bool? = nil) {
            self.verified = verified
            self.primary = primary
            self.reservedForSecondFactor = reservedForSecondFactor
        }
    }
}

extension ClerkContracts1.PhoneNumbers.Request {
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

extension ClerkContracts1.PhoneNumbers {
    public enum Reply {}
}

extension ClerkContracts1.PhoneNumbers.Reply {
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

extension ClerkContracts1.PhoneNumbers.Reply {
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
