public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TrustedDevice: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.TrustedDevice.Object
        public var id: String
        public var platform: Clerk.TrustedDevice.Platform
        public var appIdentifier: String
        public let algorithm: Clerk.TrustedDevice.Algorithm
        public var status: Clerk.TrustedDevice.Status
        public var createdAt: Int64
        public var updatedAt: Int64
        public var name: String?
        public var lastUsedAt: Int64?
        public var revokedAt: Int64?

        public init(
            id: String,
            platform: Clerk.TrustedDevice.Platform,
            appIdentifier: String,
            status: Clerk.TrustedDevice.Status,
            createdAt: Int64,
            updatedAt: Int64,
            name: String? = nil,
            lastUsedAt: Int64? = nil,
            revokedAt: Int64? = nil
        ) {
            self.id = id
            self.platform = platform
            self.appIdentifier = appIdentifier
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.lastUsedAt = lastUsedAt
            self.revokedAt = revokedAt
            self.object = .trustedDevice
            self.algorithm = .es256
        }

        private init(
            object: Clerk.TrustedDevice.Object,
            id: String,
            platform: Clerk.TrustedDevice.Platform,
            appIdentifier: String,
            algorithm: Clerk.TrustedDevice.Algorithm,
            status: Clerk.TrustedDevice.Status,
            createdAt: Int64,
            updatedAt: Int64,
            name: String?,
            lastUsedAt: Int64?,
            revokedAt: Int64?
        ) {
            self.object = object
            self.id = id
            self.platform = platform
            self.appIdentifier = appIdentifier
            self.algorithm = algorithm
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.name = name
            self.lastUsedAt = lastUsedAt
            self.revokedAt = revokedAt
        }
    }
}

extension Clerk.TrustedDevice.Object {
    public var description: String { rawValue }
}

extension Clerk.TrustedDevice.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ios": .ios
            case "android": .android
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ios: "ios"
        case .android: "android"
        case .other(let value): value
        }
    }
}

extension Clerk.TrustedDevice.Algorithm {
    public var description: String { rawValue }
}

extension Clerk.TrustedDevice.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension Clerk.TrustedDevice {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case trustedDevice = "trusted_device"
    }
}

extension Clerk.TrustedDevice {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ios
        case android
        case other(String)
    }
}

extension Clerk.TrustedDevice {
    public enum Algorithm: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case es256 = "ES256"
    }
}

extension Clerk.TrustedDevice {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case revoked
        case other(String)
    }
}
