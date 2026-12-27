public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogContext: Hashable, Sendable, JSON.Coded {
        public var environment: Clerk.LogEnvironmentContext?
        public var device: Clerk.LogDeviceContext?

        public init(environment: Clerk.LogEnvironmentContext? = nil, device: Clerk.LogDeviceContext? = nil) {
            self.environment = environment
            self.device = device
        }
    }
}
