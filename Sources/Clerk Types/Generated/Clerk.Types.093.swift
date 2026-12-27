import Coder_Macros
public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JWKSEd25519PublicKey: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var alg: String
        public var use: String
        public let kty: Clerk.JWKSEd25519PublicKey.Kty
        public let crv: Clerk.JWKSEd25519PublicKey.Crv
        public var x: String
        public var x5c: [String]?
        public var x5t: String?
        @Named("x5t#S256")
        public var x5tS256: String?
        public var x5u: String?

        public init(kid: String, alg: String, use: String, x: String, x5c: [String]? = nil, x5t: String? = nil, x5tS256: String? = nil, x5u: String? = nil) {
            self.kid = kid
            self.alg = alg
            self.use = use
            self.x = x
            self.x5c = x5c
            self.x5t = x5t
            self.x5tS256 = x5tS256
            self.x5u = x5u
            self.kty = .okp
            self.crv = .ed25519
        }

        private init(
            kid: String,
            alg: String,
            use: String,
            kty: Clerk.JWKSEd25519PublicKey.Kty,
            crv: Clerk.JWKSEd25519PublicKey.Crv,
            x: String,
            x5c: [String]?,
            x5t: String?,
            x5tS256: String?,
            x5u: String?
        ) {
            self.kid = kid
            self.alg = alg
            self.use = use
            self.kty = kty
            self.crv = crv
            self.x = x
            self.x5c = x5c
            self.x5t = x5t
            self.x5tS256 = x5tS256
            self.x5u = x5u
        }
    }
}

extension Clerk.JWKSEd25519PublicKey.Kty {
    public var description: String { rawValue }
}

extension Clerk.JWKSEd25519PublicKey.Crv {
    public var description: String { rawValue }
}

extension Clerk.JWKSEd25519PublicKey {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case okp = "OKP"
    }
}

extension Clerk.JWKSEd25519PublicKey {
    public enum Crv: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ed25519 = "Ed25519"
    }
}
