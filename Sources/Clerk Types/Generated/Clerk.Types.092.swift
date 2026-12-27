public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SigningKey: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.SigningKey.Object
        public var id: String
        public var kid: String
        public var algorithm: Clerk.SigningKey.Algorithm
        public var publicKey: String
        public var status: Clerk.SigningKey.Status
        public var createdAt: Int64
        public var signingStartedAt: Int64?
        public var signingStoppedAt: Int64?

        public init(
            id: String,
            kid: String,
            algorithm: Clerk.SigningKey.Algorithm,
            publicKey: String,
            status: Clerk.SigningKey.Status,
            createdAt: Int64,
            signingStartedAt: Int64? = nil,
            signingStoppedAt: Int64? = nil
        ) {
            self.id = id
            self.kid = kid
            self.algorithm = algorithm
            self.publicKey = publicKey
            self.status = status
            self.createdAt = createdAt
            self.signingStartedAt = signingStartedAt
            self.signingStoppedAt = signingStoppedAt
            self.object = .signingKey
        }

        private init(
            object: Clerk.SigningKey.Object,
            id: String,
            kid: String,
            algorithm: Clerk.SigningKey.Algorithm,
            publicKey: String,
            status: Clerk.SigningKey.Status,
            createdAt: Int64,
            signingStartedAt: Int64?,
            signingStoppedAt: Int64?
        ) {
            self.object = object
            self.id = id
            self.kid = kid
            self.algorithm = algorithm
            self.publicKey = publicKey
            self.status = status
            self.createdAt = createdAt
            self.signingStartedAt = signingStartedAt
            self.signingStoppedAt = signingStoppedAt
        }
    }
}

extension Clerk.SigningKey.Object {
    public var description: String { rawValue }
}

extension Clerk.SigningKey.Algorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RS256": .rs256
            case "ES256": .es256
            case "EdDSA": .edDsa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rs256: "RS256"
        case .es256: "ES256"
        case .edDsa: "EdDSA"
        case .other(let value): value
        }
    }
}

extension Clerk.SigningKey.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signing": .signing
            case "verify_only": .verifyOnly
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signing: "signing"
        case .verifyOnly: "verify_only"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension Clerk.SigningKey {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signingKey = "signing_key"
    }
}

extension Clerk.SigningKey {
    public enum Algorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rs256
        case es256
        case edDsa
        case other(String)
    }
}

extension Clerk.SigningKey {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signing
        case verifyOnly
        case revoked
        case other(String)
    }
}
