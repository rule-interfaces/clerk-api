public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCursorPage: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.Organization]
        public var cursor: Clerk.OrganizationCursorPage.Cursor

        public init(data: [Clerk.Organization], cursor: Clerk.OrganizationCursorPage.Cursor) {
            self.data = data
            self.cursor = cursor
        }
    }
}

extension Clerk.OrganizationCursorPage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cursor: Hashable, Sendable, JSON.Coded {
        public var hasNextPage: Bool
        public var startingAfter: String?
        public var endingBefore: String?

        public init(hasNextPage: Bool, startingAfter: String? = nil, endingBefore: String? = nil) {
            self.hasNextPage = hasNextPage
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
        }
    }
}
