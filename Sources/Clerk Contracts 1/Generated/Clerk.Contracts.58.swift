public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Machines.SecretKey {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rotate: Rotate.Interface, Sendable {
        public protocol Interface {
            func create(machineId: String, _ request: ClerkContracts1.Machines.SecretKey.Rotate.Request.Create) async throws(Clerk.Failure) -> ClerkContracts1.Machines.SecretKey.Rotate.Reply.Create
        }
    }
}

extension ClerkContracts1.Machines.SecretKey.Rotate: HTTP.Interface {}

extension ClerkContracts1.Machines.SecretKey.Rotate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/machines"
        \.machineId
        "secret_key/rotate"
        HTTP.Body.json(ClerkContracts1.Machines.SecretKey.Rotate.Request.Create.self)
    }
}

extension ClerkContracts1.Machines.SecretKey.Rotate {
    public enum Request {}
}

extension ClerkContracts1.Machines.SecretKey.Rotate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var previousTokenTtl: Int64

        public init(previousTokenTtl: Int64) {
            self.previousTokenTtl = previousTokenTtl
        }
    }
}

extension ClerkContracts1.Machines.SecretKey.Rotate {
    public enum Reply {}
}

extension ClerkContracts1.Machines.SecretKey.Rotate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts1.Machines.SecretKey.Rotate.Reply.Create.Object
        public var secret: String

        public init(secret: String) {
            self.secret = secret
            self.object = .machineSecretKey
        }

        private init(object: ClerkContracts1.Machines.SecretKey.Rotate.Reply.Create.Object, secret: String) {
            self.object = object
            self.secret = secret
        }
    }
}

extension ClerkContracts1.Machines.SecretKey.Rotate.Reply.Create.Object {
    public var description: String { rawValue }
}

extension ClerkContracts1.Machines.SecretKey.Rotate.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case machineSecretKey = "machine_secret_key"
    }
}
