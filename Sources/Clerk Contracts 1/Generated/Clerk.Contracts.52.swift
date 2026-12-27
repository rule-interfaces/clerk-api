public import Clerk_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ClerkContracts1.Instance {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrganizationSettings: OrganizationSettings.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Clerk.Failure) -> Clerk.OrganizationSettings
            func update(_ request: ClerkContracts1.Instance.OrganizationSettings.Request.Update) async throws(Clerk.Failure) -> Clerk.OrganizationSettings
        }
    }
}

extension ClerkContracts1.Instance.OrganizationSettings: HTTP.Interface {}

extension ClerkContracts1.Instance.OrganizationSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/instance/organization_settings"
    }
}

extension ClerkContracts1.Instance.OrganizationSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/instance/organization_settings"
        HTTP.Body.json(ClerkContracts1.Instance.OrganizationSettings.Request.Update.self)
    }
}

extension ClerkContracts1.Instance.OrganizationSettings {
    public enum Request {}
}

extension ClerkContracts1.Instance.OrganizationSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var maxAllowedMemberships: Int64?
        public var adminDeleteEnabled: Bool?
        public var domainsEnabled: Bool?
        public var slugDisabled: Bool?
        public var domainsEnrollmentModes: [String]?
        public var creatorRoleId: String?
        public var domainsDefaultRoleId: String?

        public init(
            enabled: Bool? = nil,
            maxAllowedMemberships: Int64? = nil,
            adminDeleteEnabled: Bool? = nil,
            domainsEnabled: Bool? = nil,
            slugDisabled: Bool? = nil,
            domainsEnrollmentModes: [String]? = nil,
            creatorRoleId: String? = nil,
            domainsDefaultRoleId: String? = nil
        ) {
            self.enabled = enabled
            self.maxAllowedMemberships = maxAllowedMemberships
            self.adminDeleteEnabled = adminDeleteEnabled
            self.domainsEnabled = domainsEnabled
            self.slugDisabled = slugDisabled
            self.domainsEnrollmentModes = domainsEnrollmentModes
            self.creatorRoleId = creatorRoleId
            self.domainsDefaultRoleId = domainsDefaultRoleId
        }
    }
}
