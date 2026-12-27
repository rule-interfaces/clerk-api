public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Passkey: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.Passkey.Object
        public var name: String
        public var lastUsedAt: Int64
        public var id: String?
        public var verification: Clerk.VerificationPasskey?

        public init(name: String, lastUsedAt: Int64, id: String? = nil, verification: Clerk.VerificationPasskey? = nil) {
            self.name = name
            self.lastUsedAt = lastUsedAt
            self.id = id
            self.verification = verification
            self.object = .passkey
        }

        private init(object: Clerk.Passkey.Object, name: String, lastUsedAt: Int64, id: String?, verification: Clerk.VerificationPasskey?) {
            self.object = object
            self.name = name
            self.lastUsedAt = lastUsedAt
            self.id = id
            self.verification = verification
        }
    }
}

extension Clerk.Passkey.Object {
    public var description: String { rawValue }
}

extension Clerk.Passkey {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkey
    }
}
