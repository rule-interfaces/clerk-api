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

extension ClerkContracts1.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logo: Logo.Interface, Sendable {
        public protocol Interface {
            func replace(organizationId: String, _ request: ClerkContracts1.Organizations.Logo.Request.Replace) async throws(Clerk.Failure) -> Clerk.OrganizationWithLogo
            func delete(organizationId: String) async throws(Clerk.Failure) -> Clerk.Organization
        }
    }
}

extension ClerkContracts1.Organizations.Logo: HTTP.Interface {}

extension ClerkContracts1.Organizations.Logo.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/organizations"
        \.organizationId
        "logo"
        HTTP.Body.multipart(ClerkContracts1.Organizations.Logo.Request.Replace.self)
    }
}

extension ClerkContracts1.Organizations.Logo.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/organizations"
        \.organizationId
        "logo"
    }
}

extension ClerkContracts1.Organizations.Logo {
    public enum Request {}
}

extension ClerkContracts1.Organizations.Logo.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var file: HTTP.Body.Multipart.File
        public var uploaderUserId: String?

        public init(file: HTTP.Body.Multipart.File, uploaderUserId: String? = nil) {
            self.file = file
            self.uploaderUserId = uploaderUserId
        }
    }
}

extension ClerkContracts1.Organizations.Logo.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        guard let file = files["file"]?.first else { return nil }
        self.init(file: file, uploaderUserId: values.uploaderUserId)
    }

    public var values: Values { .init(uploaderUserId: uploaderUserId) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        parts["file"] = [file]
        return parts
    }
}

extension ClerkContracts1.Organizations.Logo.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var uploaderUserId: String?

        public init(uploaderUserId: String? = nil) {
            self.uploaderUserId = uploaderUserId
        }
    }
}
