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

extension ClerkContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SamlConnections: SamlConnections.Interface, Sendable {
        public protocol Interface {
            func list(_ query: ClerkContracts2.SamlConnections.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.SAMLConnections
            func create(_ request: ClerkContracts2.SamlConnections.Request.Create) async throws(Clerk.Failure) -> Clerk.SAMLConnection
            func get(samlConnectionId: String) async throws(Clerk.Failure) -> Clerk.SAMLConnection
            func update(samlConnectionId: String, _ request: ClerkContracts2.SamlConnections.Request.Update) async throws(Clerk.Failure) -> Clerk.SAMLConnection
            func delete(samlConnectionId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts2.SamlConnections: HTTP.Interface {}

extension ClerkContracts2.SamlConnections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/saml_connections"
        HTTP.Query.form(ClerkContracts2.SamlConnections.Request.ListQuery.self)
    }
}

extension ClerkContracts2.SamlConnections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/saml_connections"
        HTTP.Body.json(ClerkContracts2.SamlConnections.Request.Create.self)
    }
}

extension ClerkContracts2.SamlConnections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/saml_connections"
        \.samlConnectionId
    }
}

extension ClerkContracts2.SamlConnections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/saml_connections"
        \.samlConnectionId
        HTTP.Body.json(ClerkContracts2.SamlConnections.Request.Update.self)
    }
}

extension ClerkContracts2.SamlConnections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/saml_connections"
        \.samlConnectionId
    }
}

extension ClerkContracts2.SamlConnections {
    public enum Request {}
}

extension ClerkContracts2.SamlConnections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var query: String?
        public var orderBy: String?
        public var organizationId: [String]?

        public init(limit: Int64? = nil, offset: Int64? = nil, query: String? = nil, orderBy: String? = nil, organizationId: [String]? = nil) {
            self.limit = limit
            self.offset = offset
            self.query = query
            self.orderBy = orderBy
            self.organizationId = organizationId
        }
    }
}

extension ClerkContracts2.SamlConnections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var provider: ClerkContracts2.SamlConnections.Request.Create.Provider
        public var domain: String?
        public var domains: [String]?
        public var idpEntityId: String?
        public var idpSsoUrl: String?
        public var idpCertificate: String?
        public var idpCertificates: [String]?
        public var idpMetadataUrl: String?
        public var idpMetadata: String?
        public var organizationId: String?
        public var attributeMapping: ClerkContracts2.SamlConnections.Request.Create.AttributeMapping?
        public var forceAuthn: Bool?
        public var loginHint: ClerkContracts2.SamlConnections.Request.Create.LoginHint?

        public init(
            name: String,
            provider: ClerkContracts2.SamlConnections.Request.Create.Provider,
            domain: String? = nil,
            domains: [String]? = nil,
            idpEntityId: String? = nil,
            idpSsoUrl: String? = nil,
            idpCertificate: String? = nil,
            idpCertificates: [String]? = nil,
            idpMetadataUrl: String? = nil,
            idpMetadata: String? = nil,
            organizationId: String? = nil,
            attributeMapping: ClerkContracts2.SamlConnections.Request.Create.AttributeMapping? = nil,
            forceAuthn: Bool? = nil,
            loginHint: ClerkContracts2.SamlConnections.Request.Create.LoginHint? = nil
        ) {
            self.name = name
            self.provider = provider
            self.domain = domain
            self.domains = domains
            self.idpEntityId = idpEntityId
            self.idpSsoUrl = idpSsoUrl
            self.idpCertificate = idpCertificate
            self.idpCertificates = idpCertificates
            self.idpMetadataUrl = idpMetadataUrl
            self.idpMetadata = idpMetadata
            self.organizationId = organizationId
            self.attributeMapping = attributeMapping
            self.forceAuthn = forceAuthn
            self.loginHint = loginHint
        }
    }
}

extension ClerkContracts2.SamlConnections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var domain: String?
        public var domains: [String]?
        public var idpEntityId: String?
        public var idpSsoUrl: String?
        public var idpCertificate: String?
        public var idpCertificates: [String]?
        public var idpMetadataUrl: String?
        public var idpMetadata: String?
        public var organizationId: String?
        public var attributeMapping: ClerkContracts2.SamlConnections.Request.Update.AttributeMapping?
        public var active: Bool?
        public var syncUserAttributes: Bool?
        public var allowSubdomains: Bool?
        public var allowIdpInitiated: Bool?
        public var disableAdditionalIdentifications: Bool?
        public var allowOrganizationAccountLinking: Bool?
        public var forceAuthn: Bool?
        public var loginHint: ClerkContracts2.SamlConnections.Request.Update.LoginHint?
        public var consentVerifiedDomainsDeletion: Bool?

        public init(
            name: String? = nil,
            domain: String? = nil,
            domains: [String]? = nil,
            idpEntityId: String? = nil,
            idpSsoUrl: String? = nil,
            idpCertificate: String? = nil,
            idpCertificates: [String]? = nil,
            idpMetadataUrl: String? = nil,
            idpMetadata: String? = nil,
            organizationId: String? = nil,
            attributeMapping: ClerkContracts2.SamlConnections.Request.Update.AttributeMapping? = nil,
            active: Bool? = nil,
            syncUserAttributes: Bool? = nil,
            allowSubdomains: Bool? = nil,
            allowIdpInitiated: Bool? = nil,
            disableAdditionalIdentifications: Bool? = nil,
            allowOrganizationAccountLinking: Bool? = nil,
            forceAuthn: Bool? = nil,
            loginHint: ClerkContracts2.SamlConnections.Request.Update.LoginHint? = nil,
            consentVerifiedDomainsDeletion: Bool? = nil
        ) {
            self.name = name
            self.domain = domain
            self.domains = domains
            self.idpEntityId = idpEntityId
            self.idpSsoUrl = idpSsoUrl
            self.idpCertificate = idpCertificate
            self.idpCertificates = idpCertificates
            self.idpMetadataUrl = idpMetadataUrl
            self.idpMetadata = idpMetadata
            self.organizationId = organizationId
            self.attributeMapping = attributeMapping
            self.active = active
            self.syncUserAttributes = syncUserAttributes
            self.allowSubdomains = allowSubdomains
            self.allowIdpInitiated = allowIdpInitiated
            self.disableAdditionalIdentifications = disableAdditionalIdentifications
            self.allowOrganizationAccountLinking = allowOrganizationAccountLinking
            self.forceAuthn = forceAuthn
            self.loginHint = loginHint
            self.consentVerifiedDomainsDeletion = consentVerifiedDomainsDeletion
        }
    }
}

extension ClerkContracts2.SamlConnections.Request.Create.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "saml_custom": .samlCustom
            case "saml_okta": .samlOkta
            case "saml_google": .samlGoogle
            case "saml_microsoft": .samlMicrosoft
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .samlCustom: "saml_custom"
        case .samlOkta: "saml_okta"
        case .samlGoogle: "saml_google"
        case .samlMicrosoft: "saml_microsoft"
        case .other(let value): value
        }
    }
}

extension ClerkContracts2.SamlConnections.Request.Create.LoginHint.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email_address": .emailAddress
            case "custom_attribute": .customAttribute
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailAddress: "email_address"
        case .customAttribute: "custom_attribute"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension ClerkContracts2.SamlConnections.Request.Create.LoginHint {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailAddress
        case customAttribute
        case off
        case other(String)
    }
}

extension ClerkContracts2.SamlConnections.Request.Create {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case samlCustom
        case samlOkta
        case samlGoogle
        case samlMicrosoft
        case other(String)
    }
}

extension ClerkContracts2.SamlConnections.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttributeMapping: Hashable, Sendable, JSON.Coded {
        public var userId: String?
        public var emailAddress: String?
        public var firstName: String?
        public var lastName: String?

        public init(userId: String? = nil, emailAddress: String? = nil, firstName: String? = nil, lastName: String? = nil) {
            self.userId = userId
            self.emailAddress = emailAddress
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension ClerkContracts2.SamlConnections.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginHint: Hashable, Sendable, JSON.Coded {
        public var mode: ClerkContracts2.SamlConnections.Request.Create.LoginHint.Mode
        public var source: String?

        public init(mode: ClerkContracts2.SamlConnections.Request.Create.LoginHint.Mode, source: String? = nil) {
            self.mode = mode
            self.source = source
        }
    }
}

extension ClerkContracts2.SamlConnections.Request.Update.LoginHint.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email_address": .emailAddress
            case "custom_attribute": .customAttribute
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailAddress: "email_address"
        case .customAttribute: "custom_attribute"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension ClerkContracts2.SamlConnections.Request.Update.LoginHint {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailAddress
        case customAttribute
        case off
        case other(String)
    }
}

extension ClerkContracts2.SamlConnections.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AttributeMapping: Hashable, Sendable, JSON.Coded {
        public var userId: String?
        public var emailAddress: String?
        public var firstName: String?
        public var lastName: String?

        public init(userId: String? = nil, emailAddress: String? = nil, firstName: String? = nil, lastName: String? = nil) {
            self.userId = userId
            self.emailAddress = emailAddress
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension ClerkContracts2.SamlConnections.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginHint: Hashable, Sendable, JSON.Coded {
        public var mode: ClerkContracts2.SamlConnections.Request.Update.LoginHint.Mode
        public var source: String?

        public init(mode: ClerkContracts2.SamlConnections.Request.Update.LoginHint.Mode, source: String? = nil) {
            self.mode = mode
            self.source = source
        }
    }
}
