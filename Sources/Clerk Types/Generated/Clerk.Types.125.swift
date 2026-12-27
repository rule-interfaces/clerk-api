public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationMembershipPublicUserData: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var imageUrl: String
        public var hasImage: Bool
        public var firstName: String?
        public var lastName: String?
        public var profileImageUrl: String?
        public var identifier: String?
        public var username: String?
        public var banned: Bool?
        public var deprovisioned: Bool?

        public init(
            userId: String,
            imageUrl: String,
            hasImage: Bool,
            firstName: String? = nil,
            lastName: String? = nil,
            profileImageUrl: String? = nil,
            identifier: String? = nil,
            username: String? = nil,
            banned: Bool? = nil,
            deprovisioned: Bool? = nil
        ) {
            self.userId = userId
            self.imageUrl = imageUrl
            self.hasImage = hasImage
            self.firstName = firstName
            self.lastName = lastName
            self.profileImageUrl = profileImageUrl
            self.identifier = identifier
            self.username = username
            self.banned = banned
            self.deprovisioned = deprovisioned
        }
    }
}
