public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Machines {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Scopes: Scopes.Interface, Sendable {
        public protocol Interface {
            func create(machineId: String, _ request: ClerkContracts1.Machines.Scopes.Request.Create) async throws(Clerk.Failure) -> Clerk.MachineScope
            func delete(machineId: String, otherMachineId: String) async throws(Clerk.Failure) -> ClerkContracts1.Machines.Scopes.Reply.Delete
        }
    }
}

extension ClerkContracts1.Machines.Scopes: HTTP.Interface {}

extension ClerkContracts1.Machines.Scopes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/machines"
        \.machineId
        "scopes"
        HTTP.Body.json(ClerkContracts1.Machines.Scopes.Request.Create.self)
    }
}

extension ClerkContracts1.Machines.Scopes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/machines"
        \.machineId
        "scopes"
        \.otherMachineId
    }
}

extension ClerkContracts1.Machines.Scopes {
    public enum Request {}
}

extension ClerkContracts1.Machines.Scopes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var toMachineId: String

        public init(toMachineId: String) {
            self.toMachineId = toMachineId
        }
    }
}

extension ClerkContracts1.Machines.Scopes {
    public enum Reply {}
}

extension ClerkContracts1.Machines.Scopes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts1.Machines.Scopes.Reply.Delete.Object
        public var fromMachineId: String
        public var toMachineId: String
        public let deleted: ClerkContracts1.Machines.Scopes.Reply.Delete.Deleted

        public init(fromMachineId: String, toMachineId: String) {
            self.fromMachineId = fromMachineId
            self.toMachineId = toMachineId
            self.object = .machineScope
            self.deleted = .`true`
        }

        private init(object: ClerkContracts1.Machines.Scopes.Reply.Delete.Object, fromMachineId: String, toMachineId: String, deleted: ClerkContracts1.Machines.Scopes.Reply.Delete.Deleted) {
            self.object = object
            self.fromMachineId = fromMachineId
            self.toMachineId = toMachineId
            self.deleted = deleted
        }
    }
}

extension ClerkContracts1.Machines.Scopes.Reply.Delete.Object {
    public var description: String { rawValue }
}

extension ClerkContracts1.Machines.Scopes.Reply.Delete.Deleted {
    public static var coder: Clerk.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension ClerkContracts1.Machines.Scopes.Reply.Delete {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case machineScope = "machine_scope"
    }
}

extension ClerkContracts1.Machines.Scopes.Reply.Delete {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
