public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            func create(
                sessionId: String,
                _ request: ClerkContracts1.Sessions.Tokens.Request.CreateSessionIdRequest
            ) async throws(Clerk.Failure) -> ClerkContracts1.Sessions.Tokens.Reply.CreateSessionIdRequest
            func create(
                sessionId: String,
                templateName: String,
                _ request: ClerkContracts1.Sessions.Tokens.Request.CreateSessionIdTemplateName
            ) async throws(Clerk.Failure) -> ClerkContracts1.Sessions.Tokens.Reply.CreateSessionIdTemplateName
        }
    }
}

extension ClerkContracts1.Sessions.Tokens: HTTP.Interface {}

extension ClerkContracts1.Sessions.Tokens.CreateSessionIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sessions"
        \.sessionId
        "tokens"
        HTTP.Body.json(ClerkContracts1.Sessions.Tokens.Request.CreateSessionIdRequest.self)
    }
}

extension ClerkContracts1.Sessions.Tokens.CreateSessionIdTemplateName: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sessions"
        \.sessionId
        "tokens"
        \.templateName
        HTTP.Body.json(ClerkContracts1.Sessions.Tokens.Request.CreateSessionIdTemplateName.self)
    }
}

extension ClerkContracts1.Sessions.Tokens {
    public enum Request {}
}

extension ClerkContracts1.Sessions.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSessionIdRequest: Hashable, Sendable, JSON.Coded {
        public var expiresInSeconds: Int64?

        public init(expiresInSeconds: Int64? = nil) {
            self.expiresInSeconds = expiresInSeconds
        }
    }
}

extension ClerkContracts1.Sessions.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSessionIdTemplateName: Hashable, Sendable, JSON.Coded {
        public var expiresInSeconds: Int64?

        public init(expiresInSeconds: Int64? = nil) {
            self.expiresInSeconds = expiresInSeconds
        }
    }
}

extension ClerkContracts1.Sessions.Tokens {
    public enum Reply {}
}

extension ClerkContracts1.Sessions.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSessionIdRequest: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var jwt: String?

        public init(object: String? = nil, jwt: String? = nil) {
            self.object = object
            self.jwt = jwt
        }
    }
}

extension ClerkContracts1.Sessions.Tokens.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateSessionIdTemplateName: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var jwt: String?

        public init(object: String? = nil, jwt: String? = nil) {
            self.object = object
            self.jwt = jwt
        }
    }
}
