public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureResponse: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.FeatureResponse.Object
        public var id: String
        public var name: String
        public var slug: String
        public var description: String?
        public var avatarUrl: String?

        public init(id: String, name: String, slug: String, description: String? = nil, avatarUrl: String? = nil) {
            self.id = id
            self.name = name
            self.slug = slug
            self.description = description
            self.avatarUrl = avatarUrl
            self.object = .feature
        }

        private init(object: Clerk.FeatureResponse.Object, id: String, name: String, slug: String, description: String?, avatarUrl: String?) {
            self.object = object
            self.id = id
            self.name = name
            self.slug = slug
            self.description = description
            self.avatarUrl = avatarUrl
        }
    }
}

extension Clerk.FeatureResponse.Object {
    public var description: String { rawValue }
}

extension Clerk.FeatureResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case feature
    }
}
