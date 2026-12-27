public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceRestrictions: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.InstanceRestrictions.Object
        public var allowlist: Bool
        public var blocklist: Bool
        public var allowlistBlocklistDisabledOnSignIn: Bool
        public var blockEmailSubaddresses: Bool
        public var blockDisposableEmailDomains: Bool

        public init(allowlist: Bool, blocklist: Bool, allowlistBlocklistDisabledOnSignIn: Bool, blockEmailSubaddresses: Bool, blockDisposableEmailDomains: Bool) {
            self.allowlist = allowlist
            self.blocklist = blocklist
            self.allowlistBlocklistDisabledOnSignIn = allowlistBlocklistDisabledOnSignIn
            self.blockEmailSubaddresses = blockEmailSubaddresses
            self.blockDisposableEmailDomains = blockDisposableEmailDomains
            self.object = .instanceRestrictions
        }

        private init(
            object: Clerk.InstanceRestrictions.Object,
            allowlist: Bool,
            blocklist: Bool,
            allowlistBlocklistDisabledOnSignIn: Bool,
            blockEmailSubaddresses: Bool,
            blockDisposableEmailDomains: Bool
        ) {
            self.object = object
            self.allowlist = allowlist
            self.blocklist = blocklist
            self.allowlistBlocklistDisabledOnSignIn = allowlistBlocklistDisabledOnSignIn
            self.blockEmailSubaddresses = blockEmailSubaddresses
            self.blockDisposableEmailDomains = blockDisposableEmailDomains
        }
    }
}

extension Clerk.InstanceRestrictions.Object {
    public var description: String { rawValue }
}

extension Clerk.InstanceRestrictions {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case instanceRestrictions = "instance_restrictions"
    }
}
