public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SvixURL: Hashable, Sendable, JSON.Coded {
        public var svixUrl: String

        public init(svixUrl: String) {
            self.svixUrl = svixUrl
        }
    }
}
