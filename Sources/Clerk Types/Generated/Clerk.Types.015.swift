public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserCursorPage: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.User]
        public var cursor: Clerk.UserCursorPage.Cursor

        public init(data: [Clerk.User], cursor: Clerk.UserCursorPage.Cursor) {
            self.data = data
            self.cursor = cursor
        }
    }
}

extension Clerk.UserCursorPage {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Cursor: Hashable, Sendable, JSON.Coded {
        public var hasNextPage: Bool
        public var startingAfter: String?
        public var endingBefore: String?
        public var remainingCountExact: Int64?
        public var remainingCountAtLeast: Int64?

        public init(hasNextPage: Bool, startingAfter: String? = nil, endingBefore: String? = nil, remainingCountExact: Int64? = nil, remainingCountAtLeast: Int64? = nil) {
            self.hasNextPage = hasNextPage
            self.startingAfter = startingAfter
            self.endingBefore = endingBefore
            self.remainingCountExact = remainingCountExact
            self.remainingCountAtLeast = remainingCountAtLeast
        }
    }
}
