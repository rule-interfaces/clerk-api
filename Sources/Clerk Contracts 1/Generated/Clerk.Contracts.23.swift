public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TrustedDevices: TrustedDevices.Interface, Sendable {
        public protocol Interface {
            func list(userId: String) async throws(Clerk.Failure) -> ClerkContracts1.Users.TrustedDevices.Reply.List
            func delete(userId: String, trustedDeviceId: String) async throws(Clerk.Failure) -> Clerk.TrustedDevice
        }
    }
}

extension ClerkContracts1.Users.TrustedDevices: HTTP.Interface {}

extension ClerkContracts1.Users.TrustedDevices.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "trusted_devices"
    }
}

extension ClerkContracts1.Users.TrustedDevices.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users"
        \.userId
        "trusted_devices"
        \.trustedDeviceId
    }
}

extension ClerkContracts1.Users.TrustedDevices {
    public enum Reply {}
}

extension ClerkContracts1.Users.TrustedDevices.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.TrustedDevice]
        public var totalCount: Int64

        public init(data: [Clerk.TrustedDevice], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
