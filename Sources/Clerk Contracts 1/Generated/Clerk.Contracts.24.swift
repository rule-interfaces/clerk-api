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
    public struct BiometricCredentials: BiometricCredentials.Interface, Sendable {
        public protocol Interface {
            func list(userId: String) async throws(Clerk.Failure) -> ClerkContracts1.Users.BiometricCredentials.Reply.List
            func delete(userId: String, biometricCredentialId: String) async throws(Clerk.Failure) -> Clerk.BiometricCredential
        }
    }
}

extension ClerkContracts1.Users.BiometricCredentials: HTTP.Interface {}

extension ClerkContracts1.Users.BiometricCredentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/users"
        \.userId
        "biometric_credentials"
    }
}

extension ClerkContracts1.Users.BiometricCredentials.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users"
        \.userId
        "biometric_credentials"
        \.biometricCredentialId
    }
}

extension ClerkContracts1.Users.BiometricCredentials {
    public enum Reply {}
}

extension ClerkContracts1.Users.BiometricCredentials.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var data: [Clerk.BiometricCredential]
        public var totalCount: Int64

        public init(data: [Clerk.BiometricCredential], totalCount: Int64) {
            self.data = data
            self.totalCount = totalCount
        }
    }
}
