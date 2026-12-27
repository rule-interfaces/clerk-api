public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogDeviceContext: Hashable, Sendable, JSON.Coded {
        public var ipAddress: String?
        public var userAgent: String?
        public var browser: Clerk.LogBrowserContext?
        public var deviceType: String?
        public var isMobile: Bool?
        public var location: Clerk.LogLocationContext?
        public var clerkJsVersion: String?
        public var isNative: Bool?

        public init(
            ipAddress: String? = nil,
            userAgent: String? = nil,
            browser: Clerk.LogBrowserContext? = nil,
            deviceType: String? = nil,
            isMobile: Bool? = nil,
            location: Clerk.LogLocationContext? = nil,
            clerkJsVersion: String? = nil,
            isNative: Bool? = nil
        ) {
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.browser = browser
            self.deviceType = deviceType
            self.isMobile = isMobile
            self.location = location
            self.clerkJsVersion = clerkJsVersion
            self.isNative = isNative
        }
    }
}
