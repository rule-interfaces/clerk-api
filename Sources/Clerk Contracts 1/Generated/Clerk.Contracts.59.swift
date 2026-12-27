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
    public struct SecretKey: SecretKey.Interface, Sendable {
        public protocol Interface {
            var rotate: ClerkContracts1.Machines.SecretKey.Rotate { get }
            func get(machineId: String) async throws(Clerk.Failure) -> ClerkContracts1.Machines.SecretKey.Reply.Get
        }
    }
}

extension ClerkContracts1.Machines.SecretKey: HTTP.Interface {}

extension ClerkContracts1.Machines.SecretKey.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/machines"
        \.machineId
        "secret_key"
    }
}

extension ClerkContracts1.Machines.SecretKey {
    public enum Reply {}
}

extension ClerkContracts1.Machines.SecretKey.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public let object: ClerkContracts1.Machines.SecretKey.Reply.Get.Object
        public var secret: String

        public init(secret: String) {
            self.secret = secret
            self.object = .machineSecretKey
        }

        private init(object: ClerkContracts1.Machines.SecretKey.Reply.Get.Object, secret: String) {
            self.object = object
            self.secret = secret
        }
    }
}

extension ClerkContracts1.Machines.SecretKey.Reply.Get.Object {
    public var description: String { rawValue }
}

extension ClerkContracts1.Machines.SecretKey.Reply.Get {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case machineSecretKey = "machine_secret_key"
    }
}
