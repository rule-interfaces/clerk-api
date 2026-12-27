public import Clerk_Types
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var reverifications: ClerkContracts1.Sessions.Reverifications { get }
            var tokens: ClerkContracts1.Sessions.Tokens { get }
            func list(_ query: ClerkContracts1.Sessions.Request.ListQuery) async throws(Clerk.Failure) -> [Clerk.Session]
            func create(_ request: ClerkContracts1.Sessions.Request.Create) async throws(Clerk.Failure) -> Clerk.Session
            func get(sessionId: String) async throws(Clerk.Failure) -> Clerk.Session
            func update(sessionId: String, _ request: ClerkContracts1.Sessions.Request.Update) async throws(Clerk.Failure) -> Clerk.Session
            func refresh(sessionId: String, _ request: ClerkContracts1.Sessions.Request.Refresh) async throws(Clerk.Failure) -> Clerk.SessionRefresh
            func revoke(sessionId: String, _ request: ClerkContracts1.Sessions.Request.Revoke) async throws(Clerk.Failure) -> Clerk.Session
        }
    }
}

extension ClerkContracts1.Sessions: HTTP.Interface {}

extension ClerkContracts1.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sessions"
        HTTP.Query.form(ClerkContracts1.Sessions.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Sessions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sessions"
        HTTP.Body.json(ClerkContracts1.Sessions.Request.Create.self)
    }
}

extension ClerkContracts1.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/sessions"
        \.sessionId
    }
}

extension ClerkContracts1.Sessions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/sessions"
        \.sessionId
        HTTP.Body.json(ClerkContracts1.Sessions.Request.Update.self)
    }
}

extension ClerkContracts1.Sessions.Refresh: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sessions"
        \.sessionId
        "refresh"
        HTTP.Body.json(ClerkContracts1.Sessions.Request.Refresh.self)
    }
}

extension ClerkContracts1.Sessions.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/sessions"
        \.sessionId
        "revoke"
        HTTP.Body.json(ClerkContracts1.Sessions.Request.Revoke.self)
    }
}

extension ClerkContracts1.Sessions {
    public enum Request {}
}

extension ClerkContracts1.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String?
        public var userId: String?
        public var status: ClerkContracts1.Sessions.Request.ListQuery.Status?
        public var paginated: Bool?
        public var limit: Int64?
        public var offset: Int64?

        public init(
            clientId: String? = nil,
            userId: String? = nil,
            status: ClerkContracts1.Sessions.Request.ListQuery.Status? = nil,
            paginated: Bool? = nil,
            limit: Int64? = nil,
            offset: Int64? = nil
        ) {
            self.clientId = clientId
            self.userId = userId
            self.status = status
            self.paginated = paginated
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ClerkContracts1.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var activeOrganizationId: String?

        public init(userId: String, activeOrganizationId: String? = nil) {
            self.userId = userId
            self.activeOrganizationId = activeOrganizationId
        }
    }
}

extension ClerkContracts1.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var expireAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(expireAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.expireAt = expireAt
        }
    }
}

extension ClerkContracts1.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refresh: Hashable, Sendable, JSON.Coded {
        public var expiredToken: String
        public var refreshToken: String
        public var requestOrigin: String
        public var requestHeaders: JSON?
        public var format: ClerkContracts1.Sessions.Request.Refresh.Format?
        public var requestOriginatingIp: String?

        public init(
            expiredToken: String,
            refreshToken: String,
            requestOrigin: String,
            requestHeaders: JSON? = nil,
            format: ClerkContracts1.Sessions.Request.Refresh.Format? = nil,
            requestOriginatingIp: String? = nil
        ) {
            self.expiredToken = expiredToken
            self.refreshToken = refreshToken
            self.requestOrigin = requestOrigin
            self.requestHeaders = requestHeaders
            self.format = format
            self.requestOriginatingIp = requestOriginatingIp
        }
    }
}

extension ClerkContracts1.Sessions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Revoke: Hashable, Sendable, JSON.Coded {
        public var resetDeviceTrust: Bool?
        public var resetClientTrust: Bool?

        public init(resetDeviceTrust: Bool? = nil, resetClientTrust: Bool? = nil) {
            self.resetDeviceTrust = resetDeviceTrust
            self.resetClientTrust = resetClientTrust
        }
    }
}

extension ClerkContracts1.Sessions.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension ClerkContracts1.Sessions.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case abandoned
        case active
        case ended
        case expired
        case removed
        case replaced
        case revoked
    }
}

extension ClerkContracts1.Sessions.Request.Refresh.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "token": .token
            case "cookie": .cookie
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .token: "token"
        case .cookie: "cookie"
        case .other(let value): value
        }
    }
}

extension ClerkContracts1.Sessions.Request.Refresh {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case token
        case cookie
        case other(String)
    }
}
