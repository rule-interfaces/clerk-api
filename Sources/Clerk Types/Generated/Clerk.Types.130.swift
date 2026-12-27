public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SSOBypassAllowlistPublicUserData: Hashable, Sendable, JSON.Coded {
        public var hasImage: Bool
        public var identifier: String
        public var firstName: String?
        public var lastName: String?
        public var imageUrl: String?
        public var username: String?
        public var profileImageUrl: String?

        public init(hasImage: Bool, identifier: String, firstName: String? = nil, lastName: String? = nil, imageUrl: String? = nil, username: String? = nil, profileImageUrl: String? = nil) {
            self.hasImage = hasImage
            self.identifier = identifier
            self.firstName = firstName
            self.lastName = lastName
            self.imageUrl = imageUrl
            self.username = username
            self.profileImageUrl = profileImageUrl
        }
    }
}
