public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InstanceCommunication: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.InstanceCommunication.Object
        public var blockedCountryCodes: [String]

        public init(blockedCountryCodes: [String]) {
            self.blockedCountryCodes = blockedCountryCodes
            self.object = .instanceCommunication
        }

        private init(object: Clerk.InstanceCommunication.Object, blockedCountryCodes: [String]) {
            self.object = object
            self.blockedCountryCodes = blockedCountryCodes
        }
    }
}

extension Clerk.InstanceCommunication.Object {
    public var description: String { rawValue }
}

extension Clerk.InstanceCommunication {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case instanceCommunication = "instance_communication"
    }
}
