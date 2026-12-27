public import Clerk_Contracts_1
public import Clerk_Contracts_2
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension ClerkContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var `public`: ClerkContracts1.Public { get }
            var jwks: ClerkContracts1.Jwks { get }
            var clients: ClerkContracts1.Clients { get }
            var emailAddresses: ClerkContracts1.EmailAddresses { get }
            var users: ClerkContracts1.Users { get }
            var phoneNumbers: ClerkContracts1.PhoneNumbers { get }
            var sessions: ClerkContracts1.Sessions { get }
            var templates: ClerkContracts1.Templates { get }
            var invitations: ClerkContracts1.Invitations { get }
            var organizationInvitations: ClerkContracts1.OrganizationInvitations { get }
            var allowlistIdentifiers: ClerkContracts1.AllowlistIdentifiers { get }
            var blocklistIdentifiers: ClerkContracts1.BlocklistIdentifiers { get }
            var betaFeatures: ClerkContracts1.BetaFeatures { get }
            var actorTokens: ClerkContracts1.ActorTokens { get }
            var domains: ClerkContracts1.Domains { get }
            var instance: ClerkContracts1.Instance { get }
            var webhooks: ClerkContracts1.Webhooks { get }
            var jwtTemplates: ClerkContracts1.JwtTemplates { get }
            var machines: ClerkContracts1.Machines { get }
            var organizations: ClerkContracts1.Organizations { get }
            var organizationRoles: ClerkContracts2.OrganizationRoles { get }
            var organizationDomains: ClerkContracts2.OrganizationDomains { get }
            var proxyChecks: ClerkContracts2.ProxyChecks { get }
            var redirectUrls: ClerkContracts2.RedirectUrls { get }
            var signInTokens: ClerkContracts2.SignInTokens { get }
            var signUps: ClerkContracts2.SignUps { get }
            var oauthApplications: ClerkContracts2.OauthApplications { get }
            var samlConnections: ClerkContracts2.SamlConnections { get }
            var enterpriseConnections: ClerkContracts2.EnterpriseConnections { get }
            var ssoBypassAllowlistUsers: ClerkContracts2.SsoBypassAllowlistUsers { get }
            var testingTokens: ClerkContracts2.TestingTokens { get }
            var agents: ClerkContracts2.Agents { get }
            var organizationMemberships: ClerkContracts2.OrganizationMemberships { get }
            var waitlistEntries: ClerkContracts2.WaitlistEntries { get }
            var billing: ClerkContracts2.Billing { get }
            var organizationPermissions: ClerkContracts2.OrganizationPermissions { get }
            var roleSets: ClerkContracts2.RoleSets { get }
            var logs: ClerkContracts2.Logs { get }
            var scimDirectories: ClerkContracts2.ScimDirectories { get }
            var directories: ClerkContracts2.Directories { get }
            var signingKeys: ClerkContracts2.SigningKeys { get }
            var adminPortalLinkTokens: ClerkContracts2.AdminPortalLinkTokens { get }
            var apiKeys: ClerkContracts2.ApiKeys { get }
            var m2mTokens: ClerkContracts2.M2mTokens { get }
        }
    }
}

extension ClerkContracts.API: HTTP.Interface {}

extension ClerkContracts.API {
    public typealias Public = ClerkContracts1.Public
}

extension ClerkContracts.API {
    public typealias Jwks = ClerkContracts1.Jwks
}

extension ClerkContracts.API {
    public typealias Clients = ClerkContracts1.Clients
}

extension ClerkContracts.API {
    public typealias EmailAddresses = ClerkContracts1.EmailAddresses
}

extension ClerkContracts.API {
    public typealias Users = ClerkContracts1.Users
}

extension ClerkContracts.API {
    public typealias PhoneNumbers = ClerkContracts1.PhoneNumbers
}

extension ClerkContracts.API {
    public typealias Sessions = ClerkContracts1.Sessions
}

extension ClerkContracts.API {
    public typealias Templates = ClerkContracts1.Templates
}

extension ClerkContracts.API {
    public typealias Invitations = ClerkContracts1.Invitations
}

extension ClerkContracts.API {
    public typealias OrganizationInvitations = ClerkContracts1.OrganizationInvitations
}

extension ClerkContracts.API {
    public typealias AllowlistIdentifiers = ClerkContracts1.AllowlistIdentifiers
}

extension ClerkContracts.API {
    public typealias BlocklistIdentifiers = ClerkContracts1.BlocklistIdentifiers
}

extension ClerkContracts.API {
    public typealias BetaFeatures = ClerkContracts1.BetaFeatures
}

extension ClerkContracts.API {
    public typealias ActorTokens = ClerkContracts1.ActorTokens
}

extension ClerkContracts.API {
    public typealias Domains = ClerkContracts1.Domains
}

extension ClerkContracts.API {
    public typealias Instance = ClerkContracts1.Instance
}

extension ClerkContracts.API {
    public typealias Webhooks = ClerkContracts1.Webhooks
}

extension ClerkContracts.API {
    public typealias JwtTemplates = ClerkContracts1.JwtTemplates
}

extension ClerkContracts.API {
    public typealias Machines = ClerkContracts1.Machines
}

extension ClerkContracts.API {
    public typealias Organizations = ClerkContracts1.Organizations
}

extension ClerkContracts.API {
    public typealias OrganizationRoles = ClerkContracts2.OrganizationRoles
}

extension ClerkContracts.API {
    public typealias OrganizationDomains = ClerkContracts2.OrganizationDomains
}

extension ClerkContracts.API {
    public typealias ProxyChecks = ClerkContracts2.ProxyChecks
}

extension ClerkContracts.API {
    public typealias RedirectUrls = ClerkContracts2.RedirectUrls
}

extension ClerkContracts.API {
    public typealias SignInTokens = ClerkContracts2.SignInTokens
}

extension ClerkContracts.API {
    public typealias SignUps = ClerkContracts2.SignUps
}

extension ClerkContracts.API {
    public typealias OauthApplications = ClerkContracts2.OauthApplications
}

extension ClerkContracts.API {
    public typealias SamlConnections = ClerkContracts2.SamlConnections
}

extension ClerkContracts.API {
    public typealias EnterpriseConnections = ClerkContracts2.EnterpriseConnections
}

extension ClerkContracts.API {
    public typealias SsoBypassAllowlistUsers = ClerkContracts2.SsoBypassAllowlistUsers
}

extension ClerkContracts.API {
    public typealias TestingTokens = ClerkContracts2.TestingTokens
}

extension ClerkContracts.API {
    public typealias Agents = ClerkContracts2.Agents
}

extension ClerkContracts.API {
    public typealias OrganizationMemberships = ClerkContracts2.OrganizationMemberships
}

extension ClerkContracts.API {
    public typealias WaitlistEntries = ClerkContracts2.WaitlistEntries
}

extension ClerkContracts.API {
    public typealias Billing = ClerkContracts2.Billing
}

extension ClerkContracts.API {
    public typealias OrganizationPermissions = ClerkContracts2.OrganizationPermissions
}

extension ClerkContracts.API {
    public typealias RoleSets = ClerkContracts2.RoleSets
}

extension ClerkContracts.API {
    public typealias Logs = ClerkContracts2.Logs
}

extension ClerkContracts.API {
    public typealias ScimDirectories = ClerkContracts2.ScimDirectories
}

extension ClerkContracts.API {
    public typealias Directories = ClerkContracts2.Directories
}

extension ClerkContracts.API {
    public typealias SigningKeys = ClerkContracts2.SigningKeys
}

extension ClerkContracts.API {
    public typealias AdminPortalLinkTokens = ClerkContracts2.AdminPortalLinkTokens
}

extension ClerkContracts.API {
    public typealias ApiKeys = ClerkContracts2.ApiKeys
}

extension ClerkContracts.API {
    public typealias M2mTokens = ClerkContracts2.M2mTokens
}
