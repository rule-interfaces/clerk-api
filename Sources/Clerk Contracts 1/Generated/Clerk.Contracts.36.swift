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
    public struct Templates: Templates.Interface, Sendable {
        public protocol Interface {
            func list(templateType: String, _ query: ClerkContracts1.Templates.Request.ListQuery) async throws(Clerk.Failure) -> [Clerk.Template]
            func get(templateType: String, slug: String) async throws(Clerk.Failure) -> Clerk.Template
            func upsert(templateType: String, slug: String, _ request: ClerkContracts1.Templates.Request.Upsert) async throws(Clerk.Failure) -> Clerk.Template
            func revert(templateType: String, slug: String) async throws(Clerk.Failure) -> Clerk.Template
            func preview(templateType: String, slug: String, _ request: ClerkContracts1.Templates.Request.Preview) async throws(Clerk.Failure) -> JSON
            func toggleDelivery(templateType: String, slug: String, _ request: ClerkContracts1.Templates.Request.ToggleDelivery) async throws(Clerk.Failure) -> Clerk.Template
        }
    }
}

extension ClerkContracts1.Templates: HTTP.Interface {}

extension ClerkContracts1.Templates.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/templates"
        \.templateType
        HTTP.Query.form(ClerkContracts1.Templates.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Templates.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/templates"
        \.templateType
        \.slug
    }
}

extension ClerkContracts1.Templates.Upsert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/templates"
        \.templateType
        \.slug
        HTTP.Body.json(ClerkContracts1.Templates.Request.Upsert.self)
    }
}

extension ClerkContracts1.Templates.Revert: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/templates"
        \.templateType
        \.slug
        "revert"
    }
}

extension ClerkContracts1.Templates.Preview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/templates"
        \.templateType
        \.slug
        "preview"
        HTTP.Body.json(ClerkContracts1.Templates.Request.Preview.self)
    }
}

extension ClerkContracts1.Templates.ToggleDelivery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/templates"
        \.templateType
        \.slug
        "toggle_delivery"
        HTTP.Body.json(ClerkContracts1.Templates.Request.ToggleDelivery.self)
    }
}

extension ClerkContracts1.Templates {
    public enum Request {}
}

extension ClerkContracts1.Templates.Request {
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

extension ClerkContracts1.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Upsert: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var subject: String?
        public var markup: String?
        public var body: String?
        public var deliveredByClerk: Bool?
        public var fromEmailName: String?
        public var replyToEmailName: String?

        public init(
            name: String? = nil,
            subject: String? = nil,
            markup: String? = nil,
            body: String? = nil,
            deliveredByClerk: Bool? = nil,
            fromEmailName: String? = nil,
            replyToEmailName: String? = nil
        ) {
            self.name = name
            self.subject = subject
            self.markup = markup
            self.body = body
            self.deliveredByClerk = deliveredByClerk
            self.fromEmailName = fromEmailName
            self.replyToEmailName = replyToEmailName
        }
    }
}

extension ClerkContracts1.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Preview: Hashable, Sendable, JSON.Coded {
        public var subject: String?
        public var body: String?
        public var fromEmailName: String?
        public var replyToEmailName: String?

        public init(subject: String? = nil, body: String? = nil, fromEmailName: String? = nil, replyToEmailName: String? = nil) {
            self.subject = subject
            self.body = body
            self.fromEmailName = fromEmailName
            self.replyToEmailName = replyToEmailName
        }
    }
}

extension ClerkContracts1.Templates.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ToggleDelivery: Hashable, Sendable, JSON.Coded {
        public var deliveredByClerk: Bool?

        public init(deliveredByClerk: Bool? = nil) {
            self.deliveredByClerk = deliveredByClerk
        }
    }
}
