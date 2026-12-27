public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogEnvironmentContext: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var application: Clerk.LogApplicationContext?
        public var domain: Clerk.LogDomainContext?
        public var primaryDomain: Clerk.LogDomainContext?

        public init(type: String? = nil, application: Clerk.LogApplicationContext? = nil, domain: Clerk.LogDomainContext? = nil, primaryDomain: Clerk.LogDomainContext? = nil) {
            self.type = type
            self.application = application
            self.domain = domain
            self.primaryDomain = primaryDomain
        }
    }
}
