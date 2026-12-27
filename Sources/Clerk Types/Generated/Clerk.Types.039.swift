public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationWithLogo: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.OrganizationWithLogo.Object
        public var id: String
        public var name: String
        public var slug: String
        public var imageUrl: String
        public var hasImage: Bool
        public var maxAllowedMemberships: Int64
        public var adminDeleteEnabled: Bool
        public var publicMetadata: JSON
        public var createdAt: Int64
        public var updatedAt: Int64
        public var membersCount: Int64?
        public var missingMemberWithElevatedPermissions: Bool?
        public var pendingInvitationsCount: Int64?
        public var selfServeSsoEnabled: Bool?
        public var selfServeDirectorySyncEnabled: Bool?
        public var privateMetadata: JSON?
        public var createdBy: String?
        public var lastActiveAt: Int64?
        public var roleSetKey: String?
        public var logoUrl: String?

        public init(
            id: String,
            name: String,
            slug: String,
            imageUrl: String,
            hasImage: Bool,
            maxAllowedMemberships: Int64,
            adminDeleteEnabled: Bool,
            publicMetadata: JSON,
            createdAt: Int64,
            updatedAt: Int64,
            membersCount: Int64? = nil,
            missingMemberWithElevatedPermissions: Bool? = nil,
            pendingInvitationsCount: Int64? = nil,
            selfServeSsoEnabled: Bool? = nil,
            selfServeDirectorySyncEnabled: Bool? = nil,
            privateMetadata: JSON? = nil,
            createdBy: String? = nil,
            lastActiveAt: Int64? = nil,
            roleSetKey: String? = nil,
            logoUrl: String? = nil
        ) {
            self.id = id
            self.name = name
            self.slug = slug
            self.imageUrl = imageUrl
            self.hasImage = hasImage
            self.maxAllowedMemberships = maxAllowedMemberships
            self.adminDeleteEnabled = adminDeleteEnabled
            self.publicMetadata = publicMetadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.membersCount = membersCount
            self.missingMemberWithElevatedPermissions = missingMemberWithElevatedPermissions
            self.pendingInvitationsCount = pendingInvitationsCount
            self.selfServeSsoEnabled = selfServeSsoEnabled
            self.selfServeDirectorySyncEnabled = selfServeDirectorySyncEnabled
            self.privateMetadata = privateMetadata
            self.createdBy = createdBy
            self.lastActiveAt = lastActiveAt
            self.roleSetKey = roleSetKey
            self.logoUrl = logoUrl
            self.object = .organization
        }

        private init(
            object: Clerk.OrganizationWithLogo.Object,
            id: String,
            name: String,
            slug: String,
            imageUrl: String,
            hasImage: Bool,
            maxAllowedMemberships: Int64,
            adminDeleteEnabled: Bool,
            publicMetadata: JSON,
            createdAt: Int64,
            updatedAt: Int64,
            membersCount: Int64?,
            missingMemberWithElevatedPermissions: Bool?,
            pendingInvitationsCount: Int64?,
            selfServeSsoEnabled: Bool?,
            selfServeDirectorySyncEnabled: Bool?,
            privateMetadata: JSON?,
            createdBy: String?,
            lastActiveAt: Int64?,
            roleSetKey: String?,
            logoUrl: String?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.slug = slug
            self.imageUrl = imageUrl
            self.hasImage = hasImage
            self.maxAllowedMemberships = maxAllowedMemberships
            self.adminDeleteEnabled = adminDeleteEnabled
            self.publicMetadata = publicMetadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.membersCount = membersCount
            self.missingMemberWithElevatedPermissions = missingMemberWithElevatedPermissions
            self.pendingInvitationsCount = pendingInvitationsCount
            self.selfServeSsoEnabled = selfServeSsoEnabled
            self.selfServeDirectorySyncEnabled = selfServeDirectorySyncEnabled
            self.privateMetadata = privateMetadata
            self.createdBy = createdBy
            self.lastActiveAt = lastActiveAt
            self.roleSetKey = roleSetKey
            self.logoUrl = logoUrl
        }
    }
}

extension Clerk.OrganizationWithLogo.Object {
    public var description: String { rawValue }
}

extension Clerk.OrganizationWithLogo {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}
