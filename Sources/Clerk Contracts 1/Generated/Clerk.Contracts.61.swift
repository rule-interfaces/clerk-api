public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Machines: Machines.Interface, Sendable {
        public protocol Interface {
            var secretKey: ClerkContracts1.Machines.SecretKey { get }
            var scopes: ClerkContracts1.Machines.Scopes { get }
            func list(_ query: ClerkContracts1.Machines.Request.ListQuery) async throws(Clerk.Failure) -> ClerkContracts1.Machines.Reply.List
            func create(_ request: ClerkContracts1.Machines.Request.Create) async throws(Clerk.Failure) -> ClerkContracts1.Machines.Reply.Create
            func get(machineId: String) async throws(Clerk.Failure) -> Clerk.Machine
            func update(machineId: String, _ request: ClerkContracts1.Machines.Request.Update) async throws(Clerk.Failure) -> Clerk.Machine
            func delete(machineId: String) async throws(Clerk.Failure) -> ClerkContracts1.Machines.Reply.Delete
        }
    }
}

extension ClerkContracts1.Machines: HTTP.Interface {}

extension ClerkContracts1.Machines.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/machines"
        HTTP.Query.form(ClerkContracts1.Machines.Request.ListQuery.self)
    }
}

extension ClerkContracts1.Machines.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/machines"
        HTTP.Body.json(ClerkContracts1.Machines.Request.Create.self)
    }
}

extension ClerkContracts1.Machines.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/machines"
        \.machineId
    }
}

extension ClerkContracts1.Machines.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/machines"
        \.machineId
        HTTP.Body.json(ClerkContracts1.Machines.Request.Update.self)
    }
}

extension ClerkContracts1.Machines.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/machines"
        \.machineId
    }
}

extension ClerkContracts1.Machines {
    public enum Request {}
}

extension ClerkContracts1.Machines.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?
        public var query: String?
        public var orderBy: String?

        public init(limit: Int64? = nil, offset: Int64? = nil, query: String? = nil, orderBy: String? = nil) {
            self.limit = limit
            self.offset = offset
            self.query = query
            self.orderBy = orderBy
        }
    }
}

extension ClerkContracts1.Machines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var scopedMachines: [String]?
        public var defaultTokenTtl: Int64?

        public init(name: String, scopedMachines: [String]? = nil, defaultTokenTtl: Int64? = nil) {
            self.name = name
            self.scopedMachines = scopedMachines
            self.defaultTokenTtl = defaultTokenTtl
        }
    }
}

extension ClerkContracts1.Machines.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var defaultTokenTtl: Int64?

        public init(name: String? = nil, defaultTokenTtl: Int64? = nil) {
            self.name = name
            self.defaultTokenTtl = defaultTokenTtl
        }
    }
}

extension ClerkContracts1.Machines {
    public enum Reply {}
}

extension ClerkContracts1.Machines.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.Machine]
        public var totalCount: Int64

        public init(data: [Clerk.Machine], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}

extension ClerkContracts1.Machines.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts1.Machines.Reply.Create.Object
        public var id: String
        public var name: String
        public var instanceId: String
        public var createdAt: Int64
        public var updatedAt: Int64
        public var scopedMachines: [Clerk.MachineWithoutScopedMachines]
        public var secretKey: String
        public var defaultTokenTtl: Int64?

        public init(
            id: String,
            name: String,
            instanceId: String,
            createdAt: Int64,
            updatedAt: Int64,
            scopedMachines: [Clerk.MachineWithoutScopedMachines],
            secretKey: String,
            defaultTokenTtl: Int64? = nil
        ) {
            self.id = id
            self.name = name
            self.instanceId = instanceId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.scopedMachines = scopedMachines
            self.secretKey = secretKey
            self.defaultTokenTtl = defaultTokenTtl
            self.object = .machine
        }

        private init(
            object: ClerkContracts1.Machines.Reply.Create.Object,
            id: String,
            name: String,
            instanceId: String,
            createdAt: Int64,
            updatedAt: Int64,
            scopedMachines: [Clerk.MachineWithoutScopedMachines],
            secretKey: String,
            defaultTokenTtl: Int64?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.instanceId = instanceId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.scopedMachines = scopedMachines
            self.secretKey = secretKey
            self.defaultTokenTtl = defaultTokenTtl
        }
    }
}

extension ClerkContracts1.Machines.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts1.Machines.Reply.Delete.Object
        public var id: String
        public let deleted: ClerkContracts1.Machines.Reply.Delete.Deleted

        public init(id: String) {
            self.id = id
            self.object = .machine
            self.deleted = .`true`
        }

        private init(object: ClerkContracts1.Machines.Reply.Delete.Object, id: String, deleted: ClerkContracts1.Machines.Reply.Delete.Deleted) {
            self.object = object
            self.id = id
            self.deleted = deleted
        }
    }
}

extension ClerkContracts1.Machines.Reply.Create.Object {
    public var description: String { rawValue }
}

extension ClerkContracts1.Machines.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case machine
    }
}

extension ClerkContracts1.Machines.Reply.Delete.Object {
    public var description: String { rawValue }
}

extension ClerkContracts1.Machines.Reply.Delete.Deleted {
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

extension ClerkContracts1.Machines.Reply.Delete {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case machine
    }
}

extension ClerkContracts1.Machines.Reply.Delete {
    public enum Deleted: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
