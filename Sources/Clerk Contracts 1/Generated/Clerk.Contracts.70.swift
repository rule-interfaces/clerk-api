public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Organizations.Memberships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func update(
                organizationId: String,
                userId: String,
                _ request: ClerkContracts1.Organizations.Memberships.Metadata.Request.Update
            ) async throws(Clerk.Failure) -> Clerk.OrganizationMembership
        }
    }
}

extension ClerkContracts1.Organizations.Memberships.Metadata: HTTP.Interface {}

extension ClerkContracts1.Organizations.Memberships.Metadata.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/organizations"
        \.organizationId
        "memberships"
        \.userId
        "metadata"
        HTTP.Body.json(ClerkContracts1.Organizations.Memberships.Metadata.Request.Update.self)
    }
}

extension ClerkContracts1.Organizations.Memberships.Metadata {
    public enum Request {}
}

extension ClerkContracts1.Organizations.Memberships.Metadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var publicMetadata: JSON?
        public var privateMetadata: JSON?

        public init(publicMetadata: JSON? = nil, privateMetadata: JSON? = nil) {
            self.publicMetadata = publicMetadata
            self.privateMetadata = privateMetadata
        }
    }
}
