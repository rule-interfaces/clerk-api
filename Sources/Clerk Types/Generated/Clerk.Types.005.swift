public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeletedObject: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var deleted: Bool
        public var id: String?
        public var slug: String?
        public var externalId: String?

        public init(object: String, deleted: Bool, id: String? = nil, slug: String? = nil, externalId: String? = nil) {
            self.object = object
            self.deleted = deleted
            self.id = id
            self.slug = slug
            self.externalId = externalId
        }
    }
}
