public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationInvitationPublicUserData: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var imageUrl: String
        public var hasImage: Bool
        public var identifier: String
        public var firstName: String?
        public var lastName: String?

        public init(userId: String, imageUrl: String, hasImage: Bool, identifier: String, firstName: String? = nil, lastName: String? = nil) {
            self.userId = userId
            self.imageUrl = imageUrl
            self.hasImage = hasImage
            self.identifier = identifier
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}
