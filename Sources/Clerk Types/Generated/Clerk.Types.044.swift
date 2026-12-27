public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDomain: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.OrganizationDomain.Object
        public var id: String
        public var organizationId: String
        public var name: String
        public var enrollmentMode: Clerk.OrganizationDomain.EnrollmentMode
        public var totalPendingInvitations: Int32
        public var totalPendingSuggestions: Int32
        public var createdAt: Int64
        public var updatedAt: Int64
        public var affiliationEmailAddress: String?
        public var affiliationVerification: Clerk.OrganizationDomain.AffiliationVerification?
        public var ownershipVerification: Clerk.OrganizationDomain.OwnershipVerification?
        public var verification: Clerk.OrganizationDomain.Verification?
        public var publicOrganizationData: Clerk.OrganizationDomain.PublicOrganizationData?

        public init(
            id: String,
            organizationId: String,
            name: String,
            enrollmentMode: Clerk.OrganizationDomain.EnrollmentMode,
            totalPendingInvitations: Int32,
            totalPendingSuggestions: Int32,
            createdAt: Int64,
            updatedAt: Int64,
            affiliationEmailAddress: String? = nil,
            affiliationVerification: Clerk.OrganizationDomain.AffiliationVerification? = nil,
            ownershipVerification: Clerk.OrganizationDomain.OwnershipVerification? = nil,
            verification: Clerk.OrganizationDomain.Verification? = nil,
            publicOrganizationData: Clerk.OrganizationDomain.PublicOrganizationData? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.name = name
            self.enrollmentMode = enrollmentMode
            self.totalPendingInvitations = totalPendingInvitations
            self.totalPendingSuggestions = totalPendingSuggestions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.affiliationEmailAddress = affiliationEmailAddress
            self.affiliationVerification = affiliationVerification
            self.ownershipVerification = ownershipVerification
            self.verification = verification
            self.publicOrganizationData = publicOrganizationData
            self.object = .organizationDomain
        }

        private init(
            object: Clerk.OrganizationDomain.Object,
            id: String,
            organizationId: String,
            name: String,
            enrollmentMode: Clerk.OrganizationDomain.EnrollmentMode,
            totalPendingInvitations: Int32,
            totalPendingSuggestions: Int32,
            createdAt: Int64,
            updatedAt: Int64,
            affiliationEmailAddress: String?,
            affiliationVerification: Clerk.OrganizationDomain.AffiliationVerification?,
            ownershipVerification: Clerk.OrganizationDomain.OwnershipVerification?,
            verification: Clerk.OrganizationDomain.Verification?,
            publicOrganizationData: Clerk.OrganizationDomain.PublicOrganizationData?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.name = name
            self.enrollmentMode = enrollmentMode
            self.totalPendingInvitations = totalPendingInvitations
            self.totalPendingSuggestions = totalPendingSuggestions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.affiliationEmailAddress = affiliationEmailAddress
            self.affiliationVerification = affiliationVerification
            self.ownershipVerification = ownershipVerification
            self.verification = verification
            self.publicOrganizationData = publicOrganizationData
        }
    }
}

extension Clerk.OrganizationDomain.Object {
    public var description: String { rawValue }
}

extension Clerk.OrganizationDomain.EnrollmentMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual_invitation": .manualInvitation
            case "automatic_invitation": .automaticInvitation
            case "automatic_suggestion": .automaticSuggestion
            case "enterprise_sso": .enterpriseSso
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manualInvitation: "manual_invitation"
        case .automaticInvitation: "automatic_invitation"
        case .automaticSuggestion: "automatic_suggestion"
        case .enterpriseSso: "enterprise_sso"
        case .other(let value): value
        }
    }
}

extension Clerk.OrganizationDomain {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension Clerk.OrganizationDomain {
    public enum EnrollmentMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manualInvitation
        case automaticInvitation
        case automaticSuggestion
        case enterpriseSso
        case other(String)
    }
}

extension Clerk.OrganizationDomain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AffiliationVerification: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var strategy: String
        public var attempts: Int64?
        public var expireAt: Int64?
        public var verifiedAt: Int64?

        public init(status: String, strategy: String, attempts: Int64? = nil, expireAt: Int64? = nil, verifiedAt: Int64? = nil) {
            self.status = status
            self.strategy = strategy
            self.attempts = attempts
            self.expireAt = expireAt
            self.verifiedAt = verifiedAt
        }
    }
}

extension Clerk.OrganizationDomain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipVerification: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var strategy: String
        public var attempts: Int64?
        public var expireAt: Int64?
        public var verifiedAt: Int64?

        public init(status: String, strategy: String, attempts: Int64? = nil, expireAt: Int64? = nil, verifiedAt: Int64? = nil) {
            self.status = status
            self.strategy = strategy
            self.attempts = attempts
            self.expireAt = expireAt
            self.verifiedAt = verifiedAt
        }
    }
}

extension Clerk.OrganizationDomain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verification: Hashable, Sendable, JSON.Coded {
        public var status: String
        public var strategy: String
        public var attempts: Int64?
        public var expireAt: Int64?
        public var verifiedAt: Int64?

        public init(status: String, strategy: String, attempts: Int64? = nil, expireAt: Int64? = nil, verifiedAt: Int64? = nil) {
            self.status = status
            self.strategy = strategy
            self.attempts = attempts
            self.expireAt = expireAt
            self.verifiedAt = verifiedAt
        }
    }
}

extension Clerk.OrganizationDomain {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublicOrganizationData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var slug: String
        public var hasImage: Bool
        public var imageUrl: String?

        public init(id: String, name: String, slug: String, hasImage: Bool, imageUrl: String? = nil) {
            self.id = id
            self.name = name
            self.slug = slug
            self.hasImage = hasImage
            self.imageUrl = imageUrl
        }
    }
}
