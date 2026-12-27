public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JWTTemplate: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.JWTTemplate.Object
        public var id: String
        public var name: String
        public var claims: JSON
        public var lifetime: Int64
        public var allowedClockSkew: Int64
        public var customSigningKey: Bool
        public var signingAlgorithm: String
        public var createdAt: Int64
        public var updatedAt: Int64

        public init(id: String, name: String, claims: JSON, lifetime: Int64, allowedClockSkew: Int64, customSigningKey: Bool, signingAlgorithm: String, createdAt: Int64, updatedAt: Int64) {
            self.id = id
            self.name = name
            self.claims = claims
            self.lifetime = lifetime
            self.allowedClockSkew = allowedClockSkew
            self.customSigningKey = customSigningKey
            self.signingAlgorithm = signingAlgorithm
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .jwtTemplate
        }

        private init(
            object: Clerk.JWTTemplate.Object,
            id: String,
            name: String,
            claims: JSON,
            lifetime: Int64,
            allowedClockSkew: Int64,
            customSigningKey: Bool,
            signingAlgorithm: String,
            createdAt: Int64,
            updatedAt: Int64
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.claims = claims
            self.lifetime = lifetime
            self.allowedClockSkew = allowedClockSkew
            self.customSigningKey = customSigningKey
            self.signingAlgorithm = signingAlgorithm
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Clerk.JWTTemplate.Object {
    public var description: String { rawValue }
}

extension Clerk.JWTTemplate {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtTemplate = "jwt_template"
    }
}
