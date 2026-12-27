public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PhoneNumber: PhoneNumber.Interface, Sendable {
        public protocol Interface {
            func replace(userId: String, _ request: ClerkContracts1.Users.PhoneNumber.Request.Replace) async throws(Clerk.Failure) -> Clerk.PhoneNumber
        }
    }
}

extension ClerkContracts1.Users.PhoneNumber: HTTP.Interface {}

extension ClerkContracts1.Users.PhoneNumber.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        "phone_number"
        HTTP.Body.json(ClerkContracts1.Users.PhoneNumber.Request.Replace.self)
    }
}

extension ClerkContracts1.Users.PhoneNumber {
    public enum Request {}
}

extension ClerkContracts1.Users.PhoneNumber.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String
        public var identificationStatus: ClerkContracts1.Users.PhoneNumber.Request.Replace.IdentificationStatus?

        public init(phoneNumber: String, identificationStatus: ClerkContracts1.Users.PhoneNumber.Request.Replace.IdentificationStatus? = nil) {
            self.phoneNumber = phoneNumber
            self.identificationStatus = identificationStatus
        }
    }
}

extension ClerkContracts1.Users.PhoneNumber.Request.Replace.IdentificationStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "verified": .verified
            case "reserved": .reserved
            case "unverified": .unverified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .verified: "verified"
        case .reserved: "reserved"
        case .unverified: "unverified"
        case .other(let value): value
        }
    }
}

extension ClerkContracts1.Users.PhoneNumber.Request.Replace {
    public enum IdentificationStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case verified
        case reserved
        case unverified
        case other(String)
    }
}
