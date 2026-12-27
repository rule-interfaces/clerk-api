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
    public struct BackupCode: BackupCode.Interface, Sendable {
        public protocol Interface {
            func delete(userId: String) async throws(Clerk.Failure) -> ClerkContracts1.Users.BackupCode.Reply.Delete
        }
    }
}

extension ClerkContracts1.Users.BackupCode: HTTP.Interface {}

extension ClerkContracts1.Users.BackupCode.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users"
        \.userId
        "backup_code"
    }
}

extension ClerkContracts1.Users.BackupCode {
    public enum Reply {}
}

extension ClerkContracts1.Users.BackupCode.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var userId: String?

        public init(userId: String? = nil) {
            self.userId = userId
        }
    }
}
