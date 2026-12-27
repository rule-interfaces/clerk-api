public import JSON
public import JSON_Macros

extension Clerk {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MachineWithoutScopedMachines: Hashable, Sendable, JSON.Coded {
        public let object: Clerk.MachineWithoutScopedMachines.Object
        public var id: String
        public var name: String
        public var instanceId: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var defaultTokenTtl: Int64?

        public init(id: String, name: String, instanceId: String, createdAt: Int64, updatedAt: Int64, defaultTokenTtl: Int64? = nil) {
            self.id = id
            self.name = name
            self.instanceId = instanceId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.defaultTokenTtl = defaultTokenTtl
            self.object = .machine
        }

        private init(object: Clerk.MachineWithoutScopedMachines.Object, id: String, name: String, instanceId: String, createdAt: Int64, updatedAt: Int64, defaultTokenTtl: Int64?) {
            self.object = object
            self.id = id
            self.name = name
            self.instanceId = instanceId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.defaultTokenTtl = defaultTokenTtl
        }
    }
}

extension Clerk.MachineWithoutScopedMachines.Object {
    public var description: String { rawValue }
}

extension Clerk.MachineWithoutScopedMachines {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case machine
    }
}
