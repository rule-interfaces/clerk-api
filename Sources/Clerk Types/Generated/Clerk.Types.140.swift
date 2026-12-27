public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingPlanFeature: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.BillingPlanFeature.Object
        public var id: String
        public var name: String
        public var description: String
        public var slug: String
        public var avatarUrl: String

        public init(id: String, name: String, description: String, slug: String, avatarUrl: String) {
            self.id = id
            self.name = name
            self.description = description
            self.slug = slug
            self.avatarUrl = avatarUrl
            self.object = .feature
        }

        private init(object: Clerk.BillingPlanFeature.Object, id: String, name: String, description: String, slug: String, avatarUrl: String) {
            self.object = object
            self.id = id
            self.name = name
            self.description = description
            self.slug = slug
            self.avatarUrl = avatarUrl
        }
    }
}

extension Clerk.BillingPlanFeature.Object {
    public var description: String { rawValue }
}

extension Clerk.BillingPlanFeature {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case feature
    }
}
