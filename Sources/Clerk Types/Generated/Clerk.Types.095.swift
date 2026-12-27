import Coder_Macros
public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JWKSRsaPublicKey: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var alg: String
        public var use: String
        public let kty: Clerk.JWKSRsaPublicKey.Kty
        public var n: String
        public var e: String
        public var x5c: [String]?
        public var x5t: String?
        @Named("x5t#S256")
        public var x5tS256: String?
        public var x5u: String?

        public init(kid: String, alg: String, use: String, n: String, e: String, x5c: [String]? = nil, x5t: String? = nil, x5tS256: String? = nil, x5u: String? = nil) {
            self.kid = kid
            self.alg = alg
            self.use = use
            self.n = n
            self.e = e
            self.x5c = x5c
            self.x5t = x5t
            self.x5tS256 = x5tS256
            self.x5u = x5u
            self.kty = .rsa
        }

        private init(kid: String, alg: String, use: String, kty: Clerk.JWKSRsaPublicKey.Kty, n: String, e: String, x5c: [String]?, x5t: String?, x5tS256: String?, x5u: String?) {
            self.kid = kid
            self.alg = alg
            self.use = use
            self.kty = kty
            self.n = n
            self.e = e
            self.x5c = x5c
            self.x5t = x5t
            self.x5tS256 = x5tS256
            self.x5u = x5u
        }
    }
}

extension Clerk.JWKSRsaPublicKey.Kty {
    public var description: String { rawValue }
}

extension Clerk.JWKSRsaPublicKey {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rsa = "RSA"
    }
}
