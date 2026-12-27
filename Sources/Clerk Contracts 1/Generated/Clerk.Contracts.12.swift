public import Clerk_Types
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
import IETF_RFC_9110
public import Interface
import JSON

extension ClerkContracts1.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProfileImage: ProfileImage.Interface, Sendable {
        public protocol Interface {
            func create(userId: String, _ request: ClerkContracts1.Users.ProfileImage.Request.Create) async throws(Clerk.Failure) -> Clerk.User
            func delete(userId: String) async throws(Clerk.Failure) -> Clerk.User
        }
    }
}

extension ClerkContracts1.Users.ProfileImage: HTTP.Interface {}

extension ClerkContracts1.Users.ProfileImage.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/users"
        \.userId
        "profile_image"
        HTTP.Body.multipart(ClerkContracts1.Users.ProfileImage.Request.Create.self)
    }
}

extension ClerkContracts1.Users.ProfileImage.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/users"
        \.userId
        "profile_image"
    }
}

extension ClerkContracts1.Users.ProfileImage {
    public enum Request {}
}

extension ClerkContracts1.Users.ProfileImage.Request {
    public struct Create: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File?

        public init(file: HTTP.Body.Multipart.File? = nil) {
            self.file = file
        }
    }
}

extension ClerkContracts1.Users.ProfileImage.Request.Create {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(file: files["file"]?.first)
    }

    public var values: Values { .init() }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = file.map { [$0] }
        return parts
    }
}

extension ClerkContracts1.Users.ProfileImage.Request.Create {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {

        public init() {
        }
    }
}
