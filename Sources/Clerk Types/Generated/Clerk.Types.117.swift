public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationInvitationWithPublicOrganizationData: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.OrganizationInvitationWithPublicOrganizationData.Object
        public var id: String
        public var emailAddress: String
        public var role: String
        public var roleName: String
        public var publicMetadata: JSON
        public var createdAt: Int64
        public var updatedAt: Int64
        public var organizationId: String?
        public var inviterId: String?
        public var publicInviterData: Clerk.OrganizationInvitationPublicUserData?
        public var status: String?
        public var privateMetadata: JSON?
        public var url: String?
        public var expiresAt: Int64?
        public var publicOrganizationData: Clerk.OrganizationInvitationPublicOrganizationData?

        public init(
            id: String,
            emailAddress: String,
            role: String,
            roleName: String,
            publicMetadata: JSON,
            createdAt: Int64,
            updatedAt: Int64,
            organizationId: String? = nil,
            inviterId: String? = nil,
            publicInviterData: Clerk.OrganizationInvitationPublicUserData? = nil,
            status: String? = nil,
            privateMetadata: JSON? = nil,
            url: String? = nil,
            expiresAt: Int64? = nil,
            publicOrganizationData: Clerk.OrganizationInvitationPublicOrganizationData? = nil
        ) {
            self.id = id
            self.emailAddress = emailAddress
            self.role = role
            self.roleName = roleName
            self.publicMetadata = publicMetadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.inviterId = inviterId
            self.publicInviterData = publicInviterData
            self.status = status
            self.privateMetadata = privateMetadata
            self.url = url
            self.expiresAt = expiresAt
            self.publicOrganizationData = publicOrganizationData
            self.object = .organizationInvitation
        }

        private init(
            object: Clerk.OrganizationInvitationWithPublicOrganizationData.Object,
            id: String,
            emailAddress: String,
            role: String,
            roleName: String,
            publicMetadata: JSON,
            createdAt: Int64,
            updatedAt: Int64,
            organizationId: String?,
            inviterId: String?,
            publicInviterData: Clerk.OrganizationInvitationPublicUserData?,
            status: String?,
            privateMetadata: JSON?,
            url: String?,
            expiresAt: Int64?,
            publicOrganizationData: Clerk.OrganizationInvitationPublicOrganizationData?
        ) {
            self.object = object
            self.id = id
            self.emailAddress = emailAddress
            self.role = role
            self.roleName = roleName
            self.publicMetadata = publicMetadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.inviterId = inviterId
            self.publicInviterData = publicInviterData
            self.status = status
            self.privateMetadata = privateMetadata
            self.url = url
            self.expiresAt = expiresAt
            self.publicOrganizationData = publicOrganizationData
        }
    }
}

extension Clerk.OrganizationInvitationWithPublicOrganizationData.Object {
    public var description: String { rawValue }
}

extension Clerk.OrganizationInvitationWithPublicOrganizationData {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationInvitation = "organization_invitation"
    }
}
