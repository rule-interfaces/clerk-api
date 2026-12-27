public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionActivityResponse: Hashable, Sendable, JSON.Coded {
        public var object: String
        public var id: String
        public var isMobile: Bool
        public var deviceType: String?
        public var browserName: String?
        public var browserVersion: String?
        public var ipAddress: String?
        public var city: String?
        public var country: String?

        public init(
            object: String,
            id: String,
            isMobile: Bool,
            deviceType: String? = nil,
            browserName: String? = nil,
            browserVersion: String? = nil,
            ipAddress: String? = nil,
            city: String? = nil,
            country: String? = nil
        ) {
            self.object = object
            self.id = id
            self.isMobile = isMobile
            self.deviceType = deviceType
            self.browserName = browserName
            self.browserVersion = browserVersion
            self.ipAddress = ipAddress
            self.city = city
            self.country = country
        }
    }
}
