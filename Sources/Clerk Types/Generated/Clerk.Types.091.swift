public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningKeys: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.SigningKey]
        public var totalCount: Int64

        public init(data: [Clerk.SigningKey], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
