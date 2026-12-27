public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JWKS: Hashable, Sendable, JSON.Coded {
        public var keys: [Clerk.JWKS.Keys]?

        public init(keys: [Clerk.JWKS.Keys]? = nil) {
            self.keys = keys
        }
    }
}

extension Clerk.JWKS.Keys {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kty"] == .string("OKP") && json["crv"] == .string("Ed25519") {
                    do throws(JSON.Error) {
                        return .jwksEd25519PrivateKey(try Clerk.JWKSEd25519PrivateKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["kty"] == .string("OKP") && json["crv"] == .string("Ed25519") { return .jwksEd25519PublicKey(try Clerk.JWKSEd25519PublicKey.coder.parse(json: json)) }
                if json.isObject && json["kty"] == .string("RSA") {
                    do throws(JSON.Error) {
                        return .jwksRsaPrivateKey(try Clerk.JWKSRsaPrivateKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["kty"] == .string("EC") {
                    do throws(JSON.Error) {
                        return .jwksEcdsaPrivateKey(try Clerk.JWKSEcdsaPrivateKey.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["kty"] == .string("EC") { return .jwksEcdsaPublicKey(try Clerk.JWKSEcdsaPublicKey.coder.parse(json: json)) }
                if json.isObject && json["kty"] == .string("RSA") { return .jwksRsaPublicKey(try Clerk.JWKSRsaPublicKey.coder.parse(json: json)) }
                if json.isObject && json["kty"] == .string("oct") { return .jwksSymmetricKey(try Clerk.JWKSSymmetricKey.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .jwksEd25519PublicKey(let value): try Clerk.JWKSEd25519PublicKey.coder.json(value)
                case .jwksEcdsaPublicKey(let value): try Clerk.JWKSEcdsaPublicKey.coder.json(value)
                case .jwksRsaPublicKey(let value): try Clerk.JWKSRsaPublicKey.coder.json(value)
                case .jwksEd25519PrivateKey(let value): try Clerk.JWKSEd25519PrivateKey.coder.json(value)
                case .jwksEcdsaPrivateKey(let value): try Clerk.JWKSEcdsaPrivateKey.coder.json(value)
                case .jwksRsaPrivateKey(let value): try Clerk.JWKSRsaPrivateKey.coder.json(value)
                case .jwksSymmetricKey(let value): try Clerk.JWKSSymmetricKey.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Clerk.JWKS {
    public enum Keys: Hashable, Sendable, JSON.Coded {
        indirect case jwksEd25519PublicKey(Clerk.JWKSEd25519PublicKey)
        indirect case jwksEcdsaPublicKey(Clerk.JWKSEcdsaPublicKey)
        indirect case jwksRsaPublicKey(Clerk.JWKSRsaPublicKey)
        indirect case jwksEd25519PrivateKey(Clerk.JWKSEd25519PrivateKey)
        indirect case jwksEcdsaPrivateKey(Clerk.JWKSEcdsaPrivateKey)
        indirect case jwksRsaPrivateKey(Clerk.JWKSRsaPrivateKey)
        indirect case jwksSymmetricKey(Clerk.JWKSSymmetricKey)
        case other(JSON)
    }
}
