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
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func replace(userId: String, _ request: ClerkContracts1.Users.Metadata.Request.Replace) async throws(Clerk.Failure) -> Clerk.User
            func update(userId: String, _ request: ClerkContracts1.Users.Metadata.Request.Update) async throws(Clerk.Failure) -> Clerk.User
        }
    }
}

extension ClerkContracts1.Users.Metadata: HTTP.Interface {}

extension ClerkContracts1.Users.Metadata.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/users"
        \.userId
        "metadata"
        HTTP.Body.json(ClerkContracts1.Users.Metadata.Request.Replace.self)
    }
}

extension ClerkContracts1.Users.Metadata.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/users"
        \.userId
        "metadata"
        HTTP.Body.json(ClerkContracts1.Users.Metadata.Request.Update.self)
    }
}

extension ClerkContracts1.Users.Metadata {
    public enum Request {}
}

extension ClerkContracts1.Users.Metadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var publicMetadata: JSON?
        public var privateMetadata: JSON?
        public var unsafeMetadata: JSON?

        public init(publicMetadata: JSON? = nil, privateMetadata: JSON? = nil, unsafeMetadata: JSON? = nil) {
            self.publicMetadata = publicMetadata
            self.privateMetadata = privateMetadata
            self.unsafeMetadata = unsafeMetadata
        }
    }
}

extension ClerkContracts1.Users.Metadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var publicMetadata: JSON?
        public var privateMetadata: JSON?
        public var unsafeMetadata: JSON?

        public init(publicMetadata: JSON? = nil, privateMetadata: JSON? = nil, unsafeMetadata: JSON? = nil) {
            self.publicMetadata = publicMetadata
            self.privateMetadata = privateMetadata
            self.unsafeMetadata = unsafeMetadata
        }
    }
}
