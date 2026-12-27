public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogLocationContext: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?
        public var countryCode: String?

        public init(city: String? = nil, country: String? = nil, countryCode: String? = nil) {
            self.city = city
            self.country = country
            self.countryCode = countryCode
        }
    }
}
