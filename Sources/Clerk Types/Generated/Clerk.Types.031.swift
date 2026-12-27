public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationSettings: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.OrganizationSettings.Object
        public var enabled: Bool
        public var maxAllowedMemberships: Int64
        public var maxAllowedRoles: Int64
        public var maxAllowedDomains: Int64
        public var creatorRole: String
        public var adminDeleteEnabled: Bool
        public var domainsEnabled: Bool
        public var domainsEnrollmentModes: [Clerk.OrganizationSettings.DomainsEnrollmentModes]
        public var domainsDefaultRole: String
        public var maxRoleSetsAllowed: Int64?
        public var maxAllowedPermissions: Int64?
        public var slugDisabled: Bool?
        public var initialRoleSetKey: String?

        public init(
            enabled: Bool,
            maxAllowedMemberships: Int64,
            maxAllowedRoles: Int64,
            maxAllowedDomains: Int64,
            creatorRole: String,
            adminDeleteEnabled: Bool,
            domainsEnabled: Bool,
            domainsEnrollmentModes: [Clerk.OrganizationSettings.DomainsEnrollmentModes],
            domainsDefaultRole: String,
            maxRoleSetsAllowed: Int64? = nil,
            maxAllowedPermissions: Int64? = nil,
            slugDisabled: Bool? = nil,
            initialRoleSetKey: String? = nil
        ) {
            self.enabled = enabled
            self.maxAllowedMemberships = maxAllowedMemberships
            self.maxAllowedRoles = maxAllowedRoles
            self.maxAllowedDomains = maxAllowedDomains
            self.creatorRole = creatorRole
            self.adminDeleteEnabled = adminDeleteEnabled
            self.domainsEnabled = domainsEnabled
            self.domainsEnrollmentModes = domainsEnrollmentModes
            self.domainsDefaultRole = domainsDefaultRole
            self.maxRoleSetsAllowed = maxRoleSetsAllowed
            self.maxAllowedPermissions = maxAllowedPermissions
            self.slugDisabled = slugDisabled
            self.initialRoleSetKey = initialRoleSetKey
            self.object = .organizationSettings
        }

        private init(
            object: Clerk.OrganizationSettings.Object,
            enabled: Bool,
            maxAllowedMemberships: Int64,
            maxAllowedRoles: Int64,
            maxAllowedDomains: Int64,
            creatorRole: String,
            adminDeleteEnabled: Bool,
            domainsEnabled: Bool,
            domainsEnrollmentModes: [Clerk.OrganizationSettings.DomainsEnrollmentModes],
            domainsDefaultRole: String,
            maxRoleSetsAllowed: Int64?,
            maxAllowedPermissions: Int64?,
            slugDisabled: Bool?,
            initialRoleSetKey: String?
        ) {
            self.object = object
            self.enabled = enabled
            self.maxAllowedMemberships = maxAllowedMemberships
            self.maxAllowedRoles = maxAllowedRoles
            self.maxAllowedDomains = maxAllowedDomains
            self.creatorRole = creatorRole
            self.adminDeleteEnabled = adminDeleteEnabled
            self.domainsEnabled = domainsEnabled
            self.domainsEnrollmentModes = domainsEnrollmentModes
            self.domainsDefaultRole = domainsDefaultRole
            self.maxRoleSetsAllowed = maxRoleSetsAllowed
            self.maxAllowedPermissions = maxAllowedPermissions
            self.slugDisabled = slugDisabled
            self.initialRoleSetKey = initialRoleSetKey
        }
    }
}

extension Clerk.OrganizationSettings.Object {
    public var description: String { rawValue }
}

extension Clerk.OrganizationSettings.DomainsEnrollmentModes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "manual_invitation": .manualInvitation
            case "automatic_invitation": .automaticInvitation
            case "automatic_suggestion": .automaticSuggestion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .manualInvitation: "manual_invitation"
        case .automaticInvitation: "automatic_invitation"
        case .automaticSuggestion: "automatic_suggestion"
        case .other(let value): value
        }
    }
}

extension Clerk.OrganizationSettings {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationSettings = "organization_settings"
    }
}

extension Clerk.OrganizationSettings {
    public enum DomainsEnrollmentModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case manualInvitation
        case automaticInvitation
        case automaticSuggestion
        case other(String)
    }
}
