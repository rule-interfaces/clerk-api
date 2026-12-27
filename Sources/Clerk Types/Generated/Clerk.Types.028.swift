public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceProtect: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.InstanceProtect.Object
        public var rulesEnabled: Bool
        public var specterEnabled: Bool
        public var checksBypassed: Bool
        public var checksVerified: Bool
        public var checksExempt: Bool

        public init(rulesEnabled: Bool, specterEnabled: Bool, checksBypassed: Bool, checksVerified: Bool, checksExempt: Bool) {
            self.rulesEnabled = rulesEnabled
            self.specterEnabled = specterEnabled
            self.checksBypassed = checksBypassed
            self.checksVerified = checksVerified
            self.checksExempt = checksExempt
            self.object = .instanceProtect
        }

        private init(object: Clerk.InstanceProtect.Object, rulesEnabled: Bool, specterEnabled: Bool, checksBypassed: Bool, checksVerified: Bool, checksExempt: Bool) {
            self.object = object
            self.rulesEnabled = rulesEnabled
            self.specterEnabled = specterEnabled
            self.checksBypassed = checksBypassed
            self.checksVerified = checksVerified
            self.checksExempt = checksExempt
        }
    }
}

extension Clerk.InstanceProtect.Object {
    public var description: String { rawValue }
}

extension Clerk.InstanceProtect {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case instanceProtect = "instance_protect"
    }
}
