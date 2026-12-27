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
    public struct ActorTokens: ActorTokens.Interface, Sendable {
        public protocol Interface {
            func create(_ request: ClerkContracts1.ActorTokens.Request.Create) async throws(Clerk.Failure) -> Clerk.ActorToken
            func revoke(actorTokenId: String) async throws(Clerk.Failure) -> Clerk.ActorToken
        }
    }
}

extension ClerkContracts1.ActorTokens: HTTP.Interface {}

extension ClerkContracts1.ActorTokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/actor_tokens"
        HTTP.Body.json(ClerkContracts1.ActorTokens.Request.Create.self)
    }
}

extension ClerkContracts1.ActorTokens.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/actor_tokens"
        \.actorTokenId
        "revoke"
    }
}

extension ClerkContracts1.ActorTokens {
    public enum Request {}
}

extension ClerkContracts1.ActorTokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var actor: ClerkContracts1.ActorTokens.Request.Create.Actor
        public var expiresInSeconds: Int64?
        public var sessionMaxDurationInSeconds: Int64?

        public init(userId: String, actor: ClerkContracts1.ActorTokens.Request.Create.Actor, expiresInSeconds: Int64? = nil, sessionMaxDurationInSeconds: Int64? = nil) {
            self.userId = userId
            self.actor = actor
            self.expiresInSeconds = expiresInSeconds
            self.sessionMaxDurationInSeconds = sessionMaxDurationInSeconds
        }
    }
}

extension ClerkContracts1.ActorTokens.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var sub: String
        public var type: String?
        @Rest
        public var additional: [String: JSON]

        public init(sub: String, type: String? = nil, additional: [String: JSON] = [:]) {
            self.sub = sub
            self.type = type
            self.additional = additional
        }
    }
}
