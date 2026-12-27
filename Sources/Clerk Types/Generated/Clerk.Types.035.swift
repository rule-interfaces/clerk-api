public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MachineScope: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.MachineScope.Object
        public var fromMachineId: String
        public var toMachineId: String
        public var createdAt: Int64

        public init(fromMachineId: String, toMachineId: String, createdAt: Int64) {
            self.fromMachineId = fromMachineId
            self.toMachineId = toMachineId
            self.createdAt = createdAt
            self.object = .machineScope
        }

        private init(object: Clerk.MachineScope.Object, fromMachineId: String, toMachineId: String, createdAt: Int64) {
            self.object = object
            self.fromMachineId = fromMachineId
            self.toMachineId = toMachineId
            self.createdAt = createdAt
        }
    }
}

extension Clerk.MachineScope.Object {
    public var description: String { rawValue }
}

extension Clerk.MachineScope {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case machineScope = "machine_scope"
    }
}
