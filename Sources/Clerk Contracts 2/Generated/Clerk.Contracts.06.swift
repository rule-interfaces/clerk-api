public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SignInTokens: SignInTokens.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ClerkContracts2.SignInTokens.Request.Create) async throws(Clerk.Failure) -> Clerk.SignInToken
            func revoke(signInTokenId: String) async throws(Clerk.Failure) -> Clerk.SignInToken
        }
    }
}

extension ClerkContracts2.SignInTokens: HTTP.Interface {}

extension ClerkContracts2.SignInTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sign_in_tokens"
        HTTP.Body.json(ClerkContracts2.SignInTokens.Request.Create.self)
    }
}

extension ClerkContracts2.SignInTokens.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sign_in_tokens"
        \.signInTokenId
        "revoke"
    }
}

extension ClerkContracts2.SignInTokens {
    public enum Request {}
}

extension ClerkContracts2.SignInTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var orgId: String?
        public var expiresInSeconds: Int64?
        public var secondFactorVerification: ClerkContracts2.SignInTokens.Request.Create.SecondFactorVerification?
        public var honorLockout: Bool?

        public init(
            userId: String,
            orgId: String? = nil,
            expiresInSeconds: Int64? = nil,
            secondFactorVerification: ClerkContracts2.SignInTokens.Request.Create.SecondFactorVerification? = nil,
            honorLockout: Bool? = nil
        ) {
            self.userId = userId
            self.orgId = orgId
            self.expiresInSeconds = expiresInSeconds
            self.secondFactorVerification = secondFactorVerification
            self.honorLockout = honorLockout
        }
    }
}

extension ClerkContracts2.SignInTokens.Request.Create.SecondFactorVerification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fresh": .fresh
            case "stale": .stale
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fresh: "fresh"
        case .stale: "stale"
        case .other(let value): value
        }
    }
}

extension ClerkContracts2.SignInTokens.Request.Create {
    public enum SecondFactorVerification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fresh
        case stale
        case other(String)
    }
}
