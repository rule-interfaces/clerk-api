import Coder_Macros
public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JWKSRsaPrivateKey: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var alg: String
        public var use: String
        public let kty: Clerk.JWKSRsaPrivateKey.Kty
        public var n: String
        public var e: String
        public var d: String
        public var p: String
        public var q: String
        public var dp: String?
        public var dq: String?
        public var qi: String?
        public var x5c: [String]?
        public var x5t: String?
        @Named("x5t#S256")
        public var x5tS256: String?
        public var x5u: String?

        public init(
            kid: String,
            alg: String,
            use: String,
            n: String,
            e: String,
            d: String,
            p: String,
            q: String,
            dp: String? = nil,
            dq: String? = nil,
            qi: String? = nil,
            x5c: [String]? = nil,
            x5t: String? = nil,
            x5tS256: String? = nil,
            x5u: String? = nil
        ) {
            self.kid = kid
            self.alg = alg
            self.use = use
            self.n = n
            self.e = e
            self.d = d
            self.p = p
            self.q = q
            self.dp = dp
            self.dq = dq
            self.qi = qi
            self.x5c = x5c
            self.x5t = x5t
            self.x5tS256 = x5tS256
            self.x5u = x5u
            self.kty = .rsa
        }

        private init(
            kid: String,
            alg: String,
            use: String,
            kty: Clerk.JWKSRsaPrivateKey.Kty,
            n: String,
            e: String,
            d: String,
            p: String,
            q: String,
            dp: String?,
            dq: String?,
            qi: String?,
            x5c: [String]?,
            x5t: String?,
            x5tS256: String?,
            x5u: String?
        ) {
            self.kid = kid
            self.alg = alg
            self.use = use
            self.kty = kty
            self.n = n
            self.e = e
            self.d = d
            self.p = p
            self.q = q
            self.dp = dp
            self.dq = dq
            self.qi = qi
            self.x5c = x5c
            self.x5t = x5t
            self.x5tS256 = x5tS256
            self.x5u = x5u
        }
    }
}

extension Clerk.JWKSRsaPrivateKey.Kty {
    public var description: String { rawValue }
}

extension Clerk.JWKSRsaPrivateKey {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rsa = "RSA"
    }
}
