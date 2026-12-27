public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationInvitationPublicOrganizationData: Hashable, Sendable, JSON.Coded {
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
