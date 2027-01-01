public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EnterpriseConnection: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.EnterpriseConnection.Object
        public var id: String
        public var name: String
        public var provider: String
        public var active: Bool
        public var domains: [String]
        public var createdAt: Int64
        public var updatedAt: Int64
        public var logoPublicUrl: String?
        public var organizationId: String?
        public var syncUserAttributes: Bool?
        public var disableAdditionalIdentifications: Bool?
        public var allowOrganizationAccountLinking: Bool?
        public var customAttributes: [Clerk.EnterpriseConnection.CustomAttributes]?
        public var samlConnection: Clerk.EnterpriseConnection.SamlConnection?
        public var oauthConfig: Clerk.EnterpriseConnection.OauthConfig?

        @inline(never)
        public init(
            id: String,
            name: String,
            provider: String,
            active: Bool,
            domains: [String],
            createdAt: Int64,
            updatedAt: Int64,
            logoPublicUrl: String? = nil,
            organizationId: String? = nil,
            syncUserAttributes: Bool? = nil,
            disableAdditionalIdentifications: Bool? = nil,
            allowOrganizationAccountLinking: Bool? = nil,
            customAttributes: [Clerk.EnterpriseConnection.CustomAttributes]? = nil,
            samlConnection: Clerk.EnterpriseConnection.SamlConnection? = nil,
            oauthConfig: Clerk.EnterpriseConnection.OauthConfig? = nil
        ) {
            self.id = id
            self.name = name
            self.provider = provider
            self.active = active
            self.domains = domains
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.logoPublicUrl = logoPublicUrl
            self.organizationId = organizationId
            self.syncUserAttributes = syncUserAttributes
            self.disableAdditionalIdentifications = disableAdditionalIdentifications
            self.allowOrganizationAccountLinking = allowOrganizationAccountLinking
            self.customAttributes = customAttributes
            self.samlConnection = samlConnection
            self.oauthConfig = oauthConfig
            self.object = .enterpriseConnection
        }

        private init(
            object: Clerk.EnterpriseConnection.Object,
            id: String,
            name: String,
            provider: String,
            active: Bool,
            domains: [String],
            createdAt: Int64,
            updatedAt: Int64,
            logoPublicUrl: String?,
            organizationId: String?,
            syncUserAttributes: Bool?,
            disableAdditionalIdentifications: Bool?,
            allowOrganizationAccountLinking: Bool?,
            customAttributes: [Clerk.EnterpriseConnection.CustomAttributes]?,
            samlConnection: Clerk.EnterpriseConnection.SamlConnection?,
            oauthConfig: Clerk.EnterpriseConnection.OauthConfig?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.provider = provider
            self.active = active
            self.domains = domains
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.logoPublicUrl = logoPublicUrl
            self.organizationId = organizationId
            self.syncUserAttributes = syncUserAttributes
            self.disableAdditionalIdentifications = disableAdditionalIdentifications
            self.allowOrganizationAccountLinking = allowOrganizationAccountLinking
            self.customAttributes = customAttributes
            self.samlConnection = samlConnection
            self.oauthConfig = oauthConfig
        }
    }
}

extension Clerk.EnterpriseConnection.Object {
    public var description: String { rawValue }
}

extension Clerk.EnterpriseConnection.SamlConnection.LoginHint.Mode {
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

extension Clerk.EnterpriseConnection.SamlConnection.LoginHint {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailAddress
        case customAttribute
        case off
        case other(String)
    }
}

extension Clerk.EnterpriseConnection.SamlConnection {
    @Coded(keys: .snake)
    public struct IdpCertificates: Hashable, Sendable, JSON.Coded {
        public var certificate: String
        public var issuedAt: Int64?
        public var expiresAt: Int64?

        public init(certificate: String, issuedAt: Int64? = nil, expiresAt: Int64? = nil) {
            self.certificate = certificate
            self.issuedAt = issuedAt
            self.expiresAt = expiresAt
        }
    }
}

extension Clerk.EnterpriseConnection.SamlConnection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoginHint: Hashable, Sendable, JSON.Coded {
        public var mode: Clerk.EnterpriseConnection.SamlConnection.LoginHint.Mode
        public var source: String?

        public init(mode: Clerk.EnterpriseConnection.SamlConnection.LoginHint.Mode, source: String? = nil) {
            self.mode = mode
            self.source = source
        }
    }
}

extension Clerk.EnterpriseConnection {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case enterpriseConnection = "enterprise_connection"
    }
}

extension Clerk.EnterpriseConnection {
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

extension Clerk.EnterpriseConnection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlConnection: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var idpEntityId: String?
        public var idpSsoUrl: String?
        public var idpCertificate: String?
        public var idpCertificateIssuedAt: Int64?
        public var idpCertificateExpiresAt: Int64?
        public var idpCertificates: [Clerk.EnterpriseConnection.SamlConnection.IdpCertificates]?
        public var idpMetadataUrl: String?
        public var acsUrl: String?
        public var spEntityId: String?
        public var spMetadataUrl: String?
        public var active: Bool?
        public var allowIdpInitiated: Bool?
        public var allowSubdomains: Bool?
        public var forceAuthn: Bool?
        public var loginHint: Clerk.EnterpriseConnection.SamlConnection.LoginHint?

        public init(
            id: String? = nil,
            name: String? = nil,
            idpEntityId: String? = nil,
            idpSsoUrl: String? = nil,
            idpCertificate: String? = nil,
            idpCertificateIssuedAt: Int64? = nil,
            idpCertificateExpiresAt: Int64? = nil,
            idpCertificates: [Clerk.EnterpriseConnection.SamlConnection.IdpCertificates]? = nil,
            idpMetadataUrl: String? = nil,
            acsUrl: String? = nil,
            spEntityId: String? = nil,
            spMetadataUrl: String? = nil,
            active: Bool? = nil,
            allowIdpInitiated: Bool? = nil,
            allowSubdomains: Bool? = nil,
            forceAuthn: Bool? = nil,
            loginHint: Clerk.EnterpriseConnection.SamlConnection.LoginHint? = nil
        ) {
            self.id = id
            self.name = name
            self.idpEntityId = idpEntityId
            self.idpSsoUrl = idpSsoUrl
            self.idpCertificate = idpCertificate
            self.idpCertificateIssuedAt = idpCertificateIssuedAt
            self.idpCertificateExpiresAt = idpCertificateExpiresAt
            self.idpCertificates = idpCertificates
            self.idpMetadataUrl = idpMetadataUrl
            self.acsUrl = acsUrl
            self.spEntityId = spEntityId
            self.spMetadataUrl = spMetadataUrl
            self.active = active
            self.allowIdpInitiated = allowIdpInitiated
            self.allowSubdomains = allowSubdomains
            self.forceAuthn = forceAuthn
            self.loginHint = loginHint
        }
    }
}

extension Clerk.EnterpriseConnection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthConfig: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var providerKey: String?
        public var clientId: String?
        public var discoveryUrl: String?
        public var authUrl: String?
        public var tokenUrl: String?
        public var userInfoUrl: String?
        public var requiresPkce: Bool?
        public var logoPublicUrl: String?
        public var createdAt: Int64?
        public var updatedAt: Int64?

        public init(
            id: String? = nil,
            name: String? = nil,
            providerKey: String? = nil,
            clientId: String? = nil,
            discoveryUrl: String? = nil,
            authUrl: String? = nil,
            tokenUrl: String? = nil,
            userInfoUrl: String? = nil,
            requiresPkce: Bool? = nil,
            logoPublicUrl: String? = nil,
            createdAt: Int64? = nil,
            updatedAt: Int64? = nil
        ) {
            self.id = id
            self.name = name
            self.providerKey = providerKey
            self.clientId = clientId
            self.discoveryUrl = discoveryUrl
            self.authUrl = authUrl
            self.tokenUrl = tokenUrl
            self.userInfoUrl = userInfoUrl
            self.requiresPkce = requiresPkce
            self.logoPublicUrl = logoPublicUrl
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
