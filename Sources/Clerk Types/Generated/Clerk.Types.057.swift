public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SAMLConnection: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.SAMLConnection.Object
        public var id: String
        public var name: String
        public var idpCertificates: [Clerk.SAMLConnection.IdpCertificates]
        public var acsUrl: String
        public var spEntityId: String
        public var spMetadataUrl: String
        public var active: Bool
        public var provider: String
        public var userCount: Int64
        public var syncUserAttributes: Bool
        public var allowSubdomains: Bool
        public var allowIdpInitiated: Bool
        public var disableAdditionalIdentifications: Bool
        public var allowOrganizationAccountLinking: Bool
        public var forceAuthn: Bool
        public var loginHint: Clerk.SAMLConnectionLoginHint
        public var createdAt: Int64
        public var updatedAt: Int64
        public var domain: String?
        public var domains: [String]?
        public var idpEntityId: String?
        public var idpSsoUrl: String?
        public var idpCertificate: String?
        public var idpCertificateIssuedAt: Int64?
        public var idpCertificateExpiresAt: Int64?
        public var idpMetadataUrl: String?
        public var idpMetadata: String?
        public var organizationId: String?
        public var attributeMapping: Clerk.SAMLConnectionAttributeMapping?
        public var enterpriseConnectionId: String?

        public init(
            id: String,
            name: String,
            idpCertificates: [Clerk.SAMLConnection.IdpCertificates],
            acsUrl: String,
            spEntityId: String,
            spMetadataUrl: String,
            active: Bool,
            provider: String,
            userCount: Int64,
            syncUserAttributes: Bool,
            allowSubdomains: Bool,
            allowIdpInitiated: Bool,
            disableAdditionalIdentifications: Bool,
            allowOrganizationAccountLinking: Bool,
            forceAuthn: Bool,
            loginHint: Clerk.SAMLConnectionLoginHint,
            createdAt: Int64,
            updatedAt: Int64,
            domain: String? = nil,
            domains: [String]? = nil,
            idpEntityId: String? = nil,
            idpSsoUrl: String? = nil,
            idpCertificate: String? = nil,
            idpCertificateIssuedAt: Int64? = nil,
            idpCertificateExpiresAt: Int64? = nil,
            idpMetadataUrl: String? = nil,
            idpMetadata: String? = nil,
            organizationId: String? = nil,
            attributeMapping: Clerk.SAMLConnectionAttributeMapping? = nil,
            enterpriseConnectionId: String? = nil
        ) {
            self.id = id
            self.name = name
            self.idpCertificates = idpCertificates
            self.acsUrl = acsUrl
            self.spEntityId = spEntityId
            self.spMetadataUrl = spMetadataUrl
            self.active = active
            self.provider = provider
            self.userCount = userCount
            self.syncUserAttributes = syncUserAttributes
            self.allowSubdomains = allowSubdomains
            self.allowIdpInitiated = allowIdpInitiated
            self.disableAdditionalIdentifications = disableAdditionalIdentifications
            self.allowOrganizationAccountLinking = allowOrganizationAccountLinking
            self.forceAuthn = forceAuthn
            self.loginHint = loginHint
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.domain = domain
            self.domains = domains
            self.idpEntityId = idpEntityId
            self.idpSsoUrl = idpSsoUrl
            self.idpCertificate = idpCertificate
            self.idpCertificateIssuedAt = idpCertificateIssuedAt
            self.idpCertificateExpiresAt = idpCertificateExpiresAt
            self.idpMetadataUrl = idpMetadataUrl
            self.idpMetadata = idpMetadata
            self.organizationId = organizationId
            self.attributeMapping = attributeMapping
            self.enterpriseConnectionId = enterpriseConnectionId
            self.object = .samlConnection
        }

        private init(
            object: Clerk.SAMLConnection.Object,
            id: String,
            name: String,
            idpCertificates: [Clerk.SAMLConnection.IdpCertificates],
            acsUrl: String,
            spEntityId: String,
            spMetadataUrl: String,
            active: Bool,
            provider: String,
            userCount: Int64,
            syncUserAttributes: Bool,
            allowSubdomains: Bool,
            allowIdpInitiated: Bool,
            disableAdditionalIdentifications: Bool,
            allowOrganizationAccountLinking: Bool,
            forceAuthn: Bool,
            loginHint: Clerk.SAMLConnectionLoginHint,
            createdAt: Int64,
            updatedAt: Int64,
            domain: String?,
            domains: [String]?,
            idpEntityId: String?,
            idpSsoUrl: String?,
            idpCertificate: String?,
            idpCertificateIssuedAt: Int64?,
            idpCertificateExpiresAt: Int64?,
            idpMetadataUrl: String?,
            idpMetadata: String?,
            organizationId: String?,
            attributeMapping: Clerk.SAMLConnectionAttributeMapping?,
            enterpriseConnectionId: String?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.idpCertificates = idpCertificates
            self.acsUrl = acsUrl
            self.spEntityId = spEntityId
            self.spMetadataUrl = spMetadataUrl
            self.active = active
            self.provider = provider
            self.userCount = userCount
            self.syncUserAttributes = syncUserAttributes
            self.allowSubdomains = allowSubdomains
            self.allowIdpInitiated = allowIdpInitiated
            self.disableAdditionalIdentifications = disableAdditionalIdentifications
            self.allowOrganizationAccountLinking = allowOrganizationAccountLinking
            self.forceAuthn = forceAuthn
            self.loginHint = loginHint
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.domain = domain
            self.domains = domains
            self.idpEntityId = idpEntityId
            self.idpSsoUrl = idpSsoUrl
            self.idpCertificate = idpCertificate
            self.idpCertificateIssuedAt = idpCertificateIssuedAt
            self.idpCertificateExpiresAt = idpCertificateExpiresAt
            self.idpMetadataUrl = idpMetadataUrl
            self.idpMetadata = idpMetadata
            self.organizationId = organizationId
            self.attributeMapping = attributeMapping
            self.enterpriseConnectionId = enterpriseConnectionId
        }
    }
}

extension Clerk.SAMLConnection.Object {
    public var description: String { rawValue }
}

extension Clerk.SAMLConnection {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case samlConnection = "saml_connection"
    }
}

extension Clerk.SAMLConnection {
    @Coded(keys: .snake, nulls: .omitted)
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
