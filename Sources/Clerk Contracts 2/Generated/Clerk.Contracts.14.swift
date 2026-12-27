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
    public struct EnterpriseConnections: EnterpriseConnections.Interface, Sendable {
        public protocol Interface {
            var testRuns: ClerkContracts2.EnterpriseConnections.TestRuns { get }
            func list(_ query: ClerkContracts2.EnterpriseConnections.Request.ListQuery) async throws(Clerk.Failure) -> Clerk.EnterpriseConnections
            func create(_ request: ClerkContracts2.EnterpriseConnections.Request.Create) async throws(Clerk.Failure) -> Clerk.EnterpriseConnection
            func get(enterpriseConnectionId: String) async throws(Clerk.Failure) -> Clerk.EnterpriseConnection
            func update(enterpriseConnectionId: String, _ request: ClerkContracts2.EnterpriseConnections.Request.Update) async throws(Clerk.Failure) -> Clerk.EnterpriseConnection
            func delete(enterpriseConnectionId: String) async throws(Clerk.Failure) -> Clerk.DeletedObject
        }
    }
}

extension ClerkContracts2.EnterpriseConnections: HTTP.Interface {}

extension ClerkContracts2.EnterpriseConnections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/enterprise_connections"
        HTTP.Query.form(ClerkContracts2.EnterpriseConnections.Request.ListQuery.self)
    }
}

extension ClerkContracts2.EnterpriseConnections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/enterprise_connections"
        HTTP.Body.json(ClerkContracts2.EnterpriseConnections.Request.Create.self)
    }
}

extension ClerkContracts2.EnterpriseConnections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/enterprise_connections"
        \.enterpriseConnectionId
    }
}

extension ClerkContracts2.EnterpriseConnections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/enterprise_connections"
        \.enterpriseConnectionId
        HTTP.Body.json(ClerkContracts2.EnterpriseConnections.Request.Update.self)
    }
}

extension ClerkContracts2.EnterpriseConnections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/enterprise_connections"
        \.enterpriseConnectionId
    }
}

extension ClerkContracts2.EnterpriseConnections {
    public enum Request {}
}

extension ClerkContracts2.EnterpriseConnections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var organizationId: String?
        public var active: Bool?

        public init(limit: Int64? = nil, offset: Int64? = nil, organizationId: String? = nil, active: Bool? = nil) {
            self.limit = limit
            self.offset = offset
            self.organizationId = organizationId
            self.active = active
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var provider: ClerkContracts2.EnterpriseConnections.Request.Create.Provider
        public var domains: [String]
        public var organizationId: String?
        public var allowOrganizationAccountLinking: Bool?
        public var active: Bool?
        public var saml: ClerkContracts2.EnterpriseConnections.Request.Create.Saml?
        public var oidc: ClerkContracts2.EnterpriseConnections.Request.Create.Oidc?
        public var customAttributes: [ClerkContracts2.EnterpriseConnections.Request.Create.CustomAttributes]?

        public init(
            name: String,
            provider: ClerkContracts2.EnterpriseConnections.Request.Create.Provider,
            domains: [String],
            organizationId: String? = nil,
            allowOrganizationAccountLinking: Bool? = nil,
            active: Bool? = nil,
            saml: ClerkContracts2.EnterpriseConnections.Request.Create.Saml? = nil,
            oidc: ClerkContracts2.EnterpriseConnections.Request.Create.Oidc? = nil,
            customAttributes: [ClerkContracts2.EnterpriseConnections.Request.Create.CustomAttributes]? = nil
        ) {
            self.name = name
            self.provider = provider
            self.domains = domains
            self.organizationId = organizationId
            self.allowOrganizationAccountLinking = allowOrganizationAccountLinking
            self.active = active
            self.saml = saml
            self.oidc = oidc
            self.customAttributes = customAttributes
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var domains: [String]?
        public var active: Bool?
        public var syncUserAttributes: Bool?
        public var disableAdditionalIdentifications: Bool?
        public var allowOrganizationAccountLinking: Bool?
        public var organizationId: String?
        public var saml: ClerkContracts2.EnterpriseConnections.Request.Update.Saml?
        public var oidc: ClerkContracts2.EnterpriseConnections.Request.Update.Oidc?
        public var customAttributes: [ClerkContracts2.EnterpriseConnections.Request.Update.CustomAttributes]?

        public init(
            name: String? = nil,
            domains: [String]? = nil,
            active: Bool? = nil,
            syncUserAttributes: Bool? = nil,
            disableAdditionalIdentifications: Bool? = nil,
            allowOrganizationAccountLinking: Bool? = nil,
            organizationId: String? = nil,
            saml: ClerkContracts2.EnterpriseConnections.Request.Update.Saml? = nil,
            oidc: ClerkContracts2.EnterpriseConnections.Request.Update.Oidc? = nil,
            customAttributes: [ClerkContracts2.EnterpriseConnections.Request.Update.CustomAttributes]? = nil
        ) {
            self.name = name
            self.domains = domains
            self.active = active
            self.syncUserAttributes = syncUserAttributes
            self.disableAdditionalIdentifications = disableAdditionalIdentifications
            self.allowOrganizationAccountLinking = allowOrganizationAccountLinking
            self.organizationId = organizationId
            self.saml = saml
            self.oidc = oidc
            self.customAttributes = customAttributes
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.Request.Create.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "saml_custom": .samlCustom
            case "saml_okta": .samlOkta
            case "saml_google": .samlGoogle
            case "saml_microsoft": .samlMicrosoft
            case "oidc_custom": .oidcCustom
            case "oidc_github_enterprise": .oidcGithubEnterprise
            case "oidc_gitlab": .oidcGitlab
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
        case .oidcCustom: "oidc_custom"
        case .oidcGithubEnterprise: "oidc_github_enterprise"
        case .oidcGitlab: "oidc_gitlab"
        case .other(let value): value
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.Request.Create.Saml.LoginHint.Mode {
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

extension ClerkContracts2.EnterpriseConnections.Request.Create.Saml.LoginHint {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailAddress
        case customAttribute
        case off
        case other(String)
    }
}

extension ClerkContracts2.EnterpriseConnections.Request.Create.Saml {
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

extension ClerkContracts2.EnterpriseConnections.Request.Create.Saml {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginHint: Hashable, Sendable, JSON.Coded {
        public var mode: ClerkContracts2.EnterpriseConnections.Request.Create.Saml.LoginHint.Mode
        public var source: String?

        public init(mode: ClerkContracts2.EnterpriseConnections.Request.Create.Saml.LoginHint.Mode, source: String? = nil) {
            self.mode = mode
            self.source = source
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.Request.Create {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case samlCustom
        case samlOkta
        case samlGoogle
        case samlMicrosoft
        case oidcCustom
        case oidcGithubEnterprise
        case oidcGitlab
        case other(String)
    }
}

extension ClerkContracts2.EnterpriseConnections.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Saml: Hashable, Sendable, JSON.Coded {
        public var idpEntityId: String?
        public var idpSsoUrl: String?
        public var idpCertificate: String?
        public var idpCertificates: [String]?
        public var idpMetadataUrl: String?
        public var idpMetadata: String?
        public var attributeMapping: ClerkContracts2.EnterpriseConnections.Request.Create.Saml.AttributeMapping?
        public var allowSubdomains: Bool?
        public var allowIdpInitiated: Bool?
        public var forceAuthn: Bool?
        public var loginHint: ClerkContracts2.EnterpriseConnections.Request.Create.Saml.LoginHint?

        public init(
            idpEntityId: String? = nil,
            idpSsoUrl: String? = nil,
            idpCertificate: String? = nil,
            idpCertificates: [String]? = nil,
            idpMetadataUrl: String? = nil,
            idpMetadata: String? = nil,
            attributeMapping: ClerkContracts2.EnterpriseConnections.Request.Create.Saml.AttributeMapping? = nil,
            allowSubdomains: Bool? = nil,
            allowIdpInitiated: Bool? = nil,
            forceAuthn: Bool? = nil,
            loginHint: ClerkContracts2.EnterpriseConnections.Request.Create.Saml.LoginHint? = nil
        ) {
            self.idpEntityId = idpEntityId
            self.idpSsoUrl = idpSsoUrl
            self.idpCertificate = idpCertificate
            self.idpCertificates = idpCertificates
            self.idpMetadataUrl = idpMetadataUrl
            self.idpMetadata = idpMetadata
            self.attributeMapping = attributeMapping
            self.allowSubdomains = allowSubdomains
            self.allowIdpInitiated = allowIdpInitiated
            self.forceAuthn = forceAuthn
            self.loginHint = loginHint
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Oidc: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var discoveryUrl: String?
        public var authUrl: String?
        public var tokenUrl: String?
        public var userInfoUrl: String?
        public var requiresPkce: Bool?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            discoveryUrl: String? = nil,
            authUrl: String? = nil,
            tokenUrl: String? = nil,
            userInfoUrl: String? = nil,
            requiresPkce: Bool? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.discoveryUrl = discoveryUrl
            self.authUrl = authUrl
            self.tokenUrl = tokenUrl
            self.userInfoUrl = userInfoUrl
            self.requiresPkce = requiresPkce
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var key: String
        public var ssoPath: String?
        public var scimPath: String?
        public var directoryPath: String?
        public var multiValued: Bool?

        public init(name: String, key: String, ssoPath: String? = nil, scimPath: String? = nil, directoryPath: String? = nil, multiValued: Bool? = nil) {
            self.name = name
            self.key = key
            self.ssoPath = ssoPath
            self.scimPath = scimPath
            self.directoryPath = directoryPath
            self.multiValued = multiValued
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.Request.Update.Saml.LoginHint.Mode {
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

extension ClerkContracts2.EnterpriseConnections.Request.Update.Saml.LoginHint {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailAddress
        case customAttribute
        case off
        case other(String)
    }
}

extension ClerkContracts2.EnterpriseConnections.Request.Update.Saml {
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

extension ClerkContracts2.EnterpriseConnections.Request.Update.Saml {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginHint: Hashable, Sendable, JSON.Coded {
        public var mode: ClerkContracts2.EnterpriseConnections.Request.Update.Saml.LoginHint.Mode
        public var source: String?

        public init(mode: ClerkContracts2.EnterpriseConnections.Request.Update.Saml.LoginHint.Mode, source: String? = nil) {
            self.mode = mode
            self.source = source
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Saml: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var idpEntityId: String?
        public var idpSsoUrl: String?
        public var idpCertificate: String?
        public var idpCertificates: [String]?
        public var idpMetadataUrl: String?
        public var idpMetadata: String?
        public var attributeMapping: ClerkContracts2.EnterpriseConnections.Request.Update.Saml.AttributeMapping?
        public var allowSubdomains: Bool?
        public var allowIdpInitiated: Bool?
        public var forceAuthn: Bool?
        public var loginHint: ClerkContracts2.EnterpriseConnections.Request.Update.Saml.LoginHint?

        public init(
            name: String? = nil,
            idpEntityId: String? = nil,
            idpSsoUrl: String? = nil,
            idpCertificate: String? = nil,
            idpCertificates: [String]? = nil,
            idpMetadataUrl: String? = nil,
            idpMetadata: String? = nil,
            attributeMapping: ClerkContracts2.EnterpriseConnections.Request.Update.Saml.AttributeMapping? = nil,
            allowSubdomains: Bool? = nil,
            allowIdpInitiated: Bool? = nil,
            forceAuthn: Bool? = nil,
            loginHint: ClerkContracts2.EnterpriseConnections.Request.Update.Saml.LoginHint? = nil
        ) {
            self.name = name
            self.idpEntityId = idpEntityId
            self.idpSsoUrl = idpSsoUrl
            self.idpCertificate = idpCertificate
            self.idpCertificates = idpCertificates
            self.idpMetadataUrl = idpMetadataUrl
            self.idpMetadata = idpMetadata
            self.attributeMapping = attributeMapping
            self.allowSubdomains = allowSubdomains
            self.allowIdpInitiated = allowIdpInitiated
            self.forceAuthn = forceAuthn
            self.loginHint = loginHint
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Oidc: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var discoveryUrl: String?
        public var authUrl: String?
        public var tokenUrl: String?
        public var userInfoUrl: String?
        public var requiresPkce: Bool?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            discoveryUrl: String? = nil,
            authUrl: String? = nil,
            tokenUrl: String? = nil,
            userInfoUrl: String? = nil,
            requiresPkce: Bool? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.discoveryUrl = discoveryUrl
            self.authUrl = authUrl
            self.tokenUrl = tokenUrl
            self.userInfoUrl = userInfoUrl
            self.requiresPkce = requiresPkce
        }
    }
}

extension ClerkContracts2.EnterpriseConnections.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var key: String
        public var ssoPath: String?
        public var scimPath: String?
        public var directoryPath: String?
        public var multiValued: Bool?

        public init(name: String, key: String, ssoPath: String? = nil, scimPath: String? = nil, directoryPath: String? = nil, multiValued: Bool? = nil) {
            self.name = name
            self.key = key
            self.ssoPath = ssoPath
            self.scimPath = scimPath
            self.directoryPath = directoryPath
            self.multiValued = multiValued
        }
    }
}
