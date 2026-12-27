public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct JwtTemplates: JwtTemplates.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ClerkContracts1.JwtTemplates.Request.ListQuery) async throws(Clerk.Failure) -> [Clerk.JWTTemplate]
            func create(_ request: ClerkContracts1.JwtTemplates.Request.Create) async throws(Clerk.Failure) -> Clerk.JWTTemplate
            func get(templateId: String) async throws(Clerk.Failure) -> Clerk.JWTTemplate
            func update(templateId: String, _ request: ClerkContracts1.JwtTemplates.Request.Update) async throws(Clerk.Failure) -> Clerk.JWTTemplate
            func delete(templateId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts1.JwtTemplates: HTTP.Interface {}

extension ClerkContracts1.JwtTemplates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/jwt_templates"
        HTTP.Query.form(ClerkContracts1.JwtTemplates.Request.ListQuery.self)
    }
}

extension ClerkContracts1.JwtTemplates.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/jwt_templates"
        HTTP.Body.json(ClerkContracts1.JwtTemplates.Request.Create.self)
    }
}

extension ClerkContracts1.JwtTemplates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/jwt_templates"
        \.templateId
    }
}

extension ClerkContracts1.JwtTemplates.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/jwt_templates"
        \.templateId
        HTTP.Body.json(ClerkContracts1.JwtTemplates.Request.Update.self)
    }
}

extension ClerkContracts1.JwtTemplates.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/jwt_templates"
        \.templateId
    }
}

extension ClerkContracts1.JwtTemplates {
    public enum Request {}
}

extension ClerkContracts1.JwtTemplates.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var paginated: Bool?
        public var limit: Int64?
        public var offset: Int64?

        public init(paginated: Bool? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.paginated = paginated
            self.limit = limit
            self.offset = offset
        }
    }
}

extension ClerkContracts1.JwtTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var claims: JSON
        public var lifetime: Int64?
        public var allowedClockSkew: Int64?
        public var customSigningKey: Bool?
        public var signingAlgorithm: String?
        public var signingKey: String?

        public init(name: String, claims: JSON, lifetime: Int64? = nil, allowedClockSkew: Int64? = nil, customSigningKey: Bool? = nil, signingAlgorithm: String? = nil, signingKey: String? = nil) {
            self.name = name
            self.claims = claims
            self.lifetime = lifetime
            self.allowedClockSkew = allowedClockSkew
            self.customSigningKey = customSigningKey
            self.signingAlgorithm = signingAlgorithm
            self.signingKey = signingKey
        }
    }
}

extension ClerkContracts1.JwtTemplates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var claims: JSON
        public var lifetime: Int64?
        public var allowedClockSkew: Int64?
        public var customSigningKey: Bool?
        public var signingAlgorithm: String?
        public var signingKey: String?

        public init(name: String, claims: JSON, lifetime: Int64? = nil, allowedClockSkew: Int64? = nil, customSigningKey: Bool? = nil, signingAlgorithm: String? = nil, signingKey: String? = nil) {
            self.name = name
            self.claims = claims
            self.lifetime = lifetime
            self.allowedClockSkew = allowedClockSkew
            self.customSigningKey = customSigningKey
            self.signingAlgorithm = signingAlgorithm
            self.signingKey = signingKey
        }
    }
}
