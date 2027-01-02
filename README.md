# clerk-api

An unofficial interface for the Clerk API. Not affiliated with or endorsed by Clerk.

Clerk's Backend API in Swift, generated from Clerk's own OpenAPI description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/clerk-api", branch: "main")`
- `.product(name: "Clerk", package: "clerk-api")`
- `.product(name: "Clerk HTTP Client", package: "clerk-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Clerk Test Support", package: "clerk-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`Clerk HTTP Client` sends the header `Clerk-API-Version: 2026-11-18`, the version the code is generated from. `swift run --traits Generator "Clerk Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.

## Products

- `Clerk` (library)
- `Clerk HTTP Client` (library)
- `Clerk Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Clerk

- `Clerk.API` (typealias)
- `Clerk.Key` (struct)
- `Clerk.Path` (struct)
- `Clerk.Path.ActorToken` (struct)
- `Clerk.Path.ActorTokens` (struct)
- `Clerk.Path.AdminPortalLinkToken` (struct)
- `Clerk.Path.AdminPortalLinkTokens` (struct)
- `Clerk.Path.Agents` (struct)
- `Clerk.Path.Agents.AgentTask` (struct)
- `Clerk.Path.Agents.Tasks` (struct)
- `Clerk.Path.AllowlistIdentifiers` (struct)
- `Clerk.Path.AllowlistIdentifiers.Item` (struct)
- `Clerk.Path.ApiKey` (struct)
- `Clerk.Path.ApiKey.Secret` (struct)
- `Clerk.Path.ApiKeys` (struct)
- `Clerk.Path.ApiKeys.Verify` (struct)
- `Clerk.Path.BetaFeatures` (struct)
- `Clerk.Path.BetaFeatures.Domain` (struct)
- `Clerk.Path.BetaFeatures.InstanceSettings` (struct)
- `Clerk.Path.Billing` (struct)
- `Clerk.Path.Billing.Plans` (struct)
- `Clerk.Path.Billing.Prices` (struct)
- `Clerk.Path.Billing.Statement` (struct)
- `Clerk.Path.Billing.Statement.PaymentAttempts` (struct)
- `Clerk.Path.Billing.Statements` (struct)
- `Clerk.Path.Billing.SubscriptionItem` (struct)
- `Clerk.Path.Billing.SubscriptionItem.Discount` (struct)
- `Clerk.Path.Billing.SubscriptionItem.Discounts` (struct)
- `Clerk.Path.Billing.SubscriptionItems` (struct)
- `Clerk.Path.BlocklistIdentifiers` (struct)
- `Clerk.Path.BlocklistIdentifiers.Item` (struct)
- `Clerk.Path.Client` (struct)
- `Clerk.Path.Clients` (struct)
- `Clerk.Path.Clients.Verify` (struct)
- `Clerk.Path.Directories` (struct)
- `Clerk.Path.Directory` (struct)
- `Clerk.Path.Directory.Group` (struct)
- `Clerk.Path.Directory.Group.Members` (struct)
- `Clerk.Path.Directory.GroupRoleMapping` (struct)
- `Clerk.Path.Directory.GroupRoleMappings` (struct)
- `Clerk.Path.Directory.Groups` (struct)
- `Clerk.Path.Domain` (struct)
- `Clerk.Path.Domains` (struct)
- `Clerk.Path.EmailAddress` (struct)
- `Clerk.Path.EmailAddresses` (struct)
- `Clerk.Path.EnterpriseConnection` (struct)
- `Clerk.Path.EnterpriseConnection.TestRuns` (struct)
- `Clerk.Path.EnterpriseConnections` (struct)
- `Clerk.Path.Instance` (struct)
- `Clerk.Path.Instance.ChangeDomain` (struct)
- `Clerk.Path.Instance.Communication` (struct)
- `Clerk.Path.Instance.OauthApplicationSettings` (struct)
- `Clerk.Path.Instance.OrganizationSettings` (struct)
- `Clerk.Path.Instance.Protect` (struct)
- `Clerk.Path.Instance.Restrictions` (struct)
- `Clerk.Path.Invitation` (struct)
- `Clerk.Path.Invitations` (struct)
- `Clerk.Path.Invitations.Bulk` (struct)
- `Clerk.Path.Jwks` (struct)
- `Clerk.Path.JwtTemplate` (struct)
- `Clerk.Path.JwtTemplates` (struct)
- `Clerk.Path.Log` (struct)
- `Clerk.Path.Logs` (struct)
- `Clerk.Path.Logs.Group` (struct)
- `Clerk.Path.Logs.Group.Events` (struct)
- `Clerk.Path.Logs.Groups` (struct)
- `Clerk.Path.Logs.Schemas` (struct)
- `Clerk.Path.Logs.Types` (struct)
- `Clerk.Path.M2mToken` (struct)
- `Clerk.Path.M2mTokens` (struct)
- `Clerk.Path.M2mTokens.Verify` (struct)
- `Clerk.Path.Machine` (struct)
- `Clerk.Path.Machine.Scope` (struct)
- `Clerk.Path.Machine.Scopes` (struct)
- `Clerk.Path.Machine.SecretKey` (struct)
- `Clerk.Path.Machine.SecretKey.Rotate` (struct)
- `Clerk.Path.Machines` (struct)
- `Clerk.Path.OauthApplication` (struct)
- `Clerk.Path.OauthApplication.Logo` (struct)
- `Clerk.Path.OauthApplications` (struct)
- `Clerk.Path.OauthApplications.AccessTokens` (struct)
- `Clerk.Path.OauthApplications.AccessTokens.Verify` (struct)
- `Clerk.Path.Organization` (struct)
- `Clerk.Path.Organization.Billing` (struct)
- `Clerk.Path.Organization.Billing.Credits` (struct)
- `Clerk.Path.Organization.Billing.Subscription` (struct)
- `Clerk.Path.Organization.Domain` (struct)
- `Clerk.Path.Organization.Domains` (struct)
- `Clerk.Path.Organization.Invitation` (struct)
- `Clerk.Path.Organization.Invitations` (struct)
- `Clerk.Path.Organization.Invitations.Bulk` (struct)
- `Clerk.Path.Organization.Invitations.Pending` (struct)
- `Clerk.Path.Organization.Logo` (struct)
- `Clerk.Path.Organization.Membership` (struct)
- `Clerk.Path.Organization.Membership.Metadata` (struct)
- `Clerk.Path.Organization.Memberships` (struct)
- `Clerk.Path.Organization.Metadata` (struct)
- `Clerk.Path.OrganizationDomains` (struct)
- `Clerk.Path.OrganizationInvitations` (struct)
- `Clerk.Path.OrganizationMemberships` (struct)
- `Clerk.Path.OrganizationPermission` (struct)
- `Clerk.Path.OrganizationPermissions` (struct)
- `Clerk.Path.OrganizationRole` (struct)
- `Clerk.Path.OrganizationRole.Permission` (struct)
- `Clerk.Path.OrganizationRole.Permissions` (struct)
- `Clerk.Path.OrganizationRoles` (struct)
- `Clerk.Path.Organizations` (struct)
- `Clerk.Path.PhoneNumber` (struct)
- `Clerk.Path.PhoneNumbers` (struct)
- `Clerk.Path.ProxyChecks` (struct)
- `Clerk.Path.Public` (struct)
- `Clerk.Path.Public.Interstitial` (struct)
- `Clerk.Path.RedirectUrl` (struct)
- `Clerk.Path.RedirectUrls` (struct)
- `Clerk.Path.RoleSet` (struct)
- `Clerk.Path.RoleSet.Roles` (struct)
- `Clerk.Path.RoleSet.Roles.Replace` (struct)
- `Clerk.Path.RoleSets` (struct)
- `Clerk.Path.SamlConnection` (struct)
- `Clerk.Path.SamlConnections` (struct)
- `Clerk.Path.ScimDirectories` (struct)
- `Clerk.Path.ScimDirectory` (struct)
- `Clerk.Path.ScimDirectory.GroupRoleMapping` (struct)
- `Clerk.Path.ScimDirectory.GroupRoleMappings` (struct)
- `Clerk.Path.Session` (struct)
- `Clerk.Path.Session.Reverification` (struct)
- `Clerk.Path.Session.Reverifications` (struct)
- `Clerk.Path.Session.Tokens` (struct)
- `Clerk.Path.Session.TokensStep` (struct)
- `Clerk.Path.Sessions` (struct)
- `Clerk.Path.SignInToken` (struct)
- `Clerk.Path.SignInTokens` (struct)
- `Clerk.Path.SignUp` (struct)
- `Clerk.Path.SignUps` (struct)
- `Clerk.Path.SigningKey` (struct)
- `Clerk.Path.SigningKeys` (struct)
- `Clerk.Path.SsoBypassAllowlistUser` (struct)
- `Clerk.Path.SsoBypassAllowlistUsers` (struct)
- `Clerk.Path.TemplateType` (struct)
- `Clerk.Path.Templates` (struct)
- `Clerk.Path.Templates.Item` (struct)
- `Clerk.Path.TestingTokens` (struct)
- `Clerk.Path.User` (struct)
- `Clerk.Path.User.BackupCode` (struct)
- `Clerk.Path.User.Billing` (struct)
- `Clerk.Path.User.Billing.Credits` (struct)
- `Clerk.Path.User.Billing.Subscription` (struct)
- `Clerk.Path.User.BiometricCredential` (struct)
- `Clerk.Path.User.BiometricCredentials` (struct)
- `Clerk.Path.User.EmailAddress` (struct)
- `Clerk.Path.User.ExternalAccount` (struct)
- `Clerk.Path.User.ExternalAccounts` (struct)
- `Clerk.Path.User.Metadata` (struct)
- `Clerk.Path.User.Mfa` (struct)
- `Clerk.Path.User.OauthAccessTokens` (struct)
- `Clerk.Path.User.OauthAccessTokensStep` (struct)
- `Clerk.Path.User.OrganizationInvitations` (struct)
- `Clerk.Path.User.OrganizationMemberships` (struct)
- `Clerk.Path.User.Passkey` (struct)
- `Clerk.Path.User.Passkeys` (struct)
- `Clerk.Path.User.Password` (struct)
- `Clerk.Path.User.Password.SetCompromised` (struct)
- `Clerk.Path.User.Password.UnsetCompromised` (struct)
- `Clerk.Path.User.PhoneNumber` (struct)
- `Clerk.Path.User.ProfileImage` (struct)
- `Clerk.Path.User.Totp` (struct)
- `Clerk.Path.User.TrustedDevice` (struct)
- `Clerk.Path.User.TrustedDevices` (struct)
- `Clerk.Path.User.Web3Wallet` (struct)
- `Clerk.Path.User.Web3Wallets` (struct)
- `Clerk.Path.Users` (struct)
- `Clerk.Path.Users.Ban` (struct)
- `Clerk.Path.Users.Count` (struct)
- `Clerk.Path.Users.Unban` (struct)
- `Clerk.Path.WaitlistEntries` (struct)
- `Clerk.Path.WaitlistEntries.Bulk` (struct)
- `Clerk.Path.WaitlistEntry` (struct)
- `Clerk.Path.Webhooks` (struct)
- `Clerk.Path.Webhooks.Svix` (struct)
- `Clerk.Path.Webhooks.SvixUrl` (struct)
- `Clerk.Version` (enum)
- `ClerkContracts` (enum)
- `ClerkContracts.API` (struct)
- `ClerkContracts.API.ActorTokens` (typealias)
- `ClerkContracts.API.AdminPortalLinkTokens` (typealias)
- `ClerkContracts.API.Agents` (typealias)
- `ClerkContracts.API.AllowlistIdentifiers` (typealias)
- `ClerkContracts.API.ApiKeys` (typealias)
- `ClerkContracts.API.BetaFeatures` (typealias)
- `ClerkContracts.API.Billing` (typealias)
- `ClerkContracts.API.BlocklistIdentifiers` (typealias)
- `ClerkContracts.API.Clients` (typealias)
- `ClerkContracts.API.Directories` (typealias)
- `ClerkContracts.API.Domains` (typealias)
- `ClerkContracts.API.EmailAddresses` (typealias)
- `ClerkContracts.API.EnterpriseConnections` (typealias)
- `ClerkContracts.API.Instance` (typealias)
- `ClerkContracts.API.Interface` (protocol)
- `ClerkContracts.API.Invitations` (typealias)
- `ClerkContracts.API.Jwks` (typealias)
- `ClerkContracts.API.JwtTemplates` (typealias)
- `ClerkContracts.API.Logs` (typealias)
- `ClerkContracts.API.M2mTokens` (typealias)
- `ClerkContracts.API.Machines` (typealias)
- `ClerkContracts.API.OauthApplications` (typealias)
- `ClerkContracts.API.OrganizationDomains` (typealias)
- `ClerkContracts.API.OrganizationInvitations` (typealias)
- `ClerkContracts.API.OrganizationMemberships` (typealias)
- `ClerkContracts.API.OrganizationPermissions` (typealias)
- `ClerkContracts.API.OrganizationRoles` (typealias)
- `ClerkContracts.API.Organizations` (typealias)
- `ClerkContracts.API.PhoneNumbers` (typealias)
- `ClerkContracts.API.ProxyChecks` (typealias)
- `ClerkContracts.API.Public` (typealias)
- `ClerkContracts.API.RedirectUrls` (typealias)
- `ClerkContracts.API.RoleSets` (typealias)
- `ClerkContracts.API.SamlConnections` (typealias)
- `ClerkContracts.API.ScimDirectories` (typealias)
- `ClerkContracts.API.Sessions` (typealias)
- `ClerkContracts.API.SignInTokens` (typealias)
- `ClerkContracts.API.SignUps` (typealias)
- `ClerkContracts.API.SigningKeys` (typealias)
- `ClerkContracts.API.SsoBypassAllowlistUsers` (typealias)
- `ClerkContracts.API.Templates` (typealias)
- `ClerkContracts.API.TestingTokens` (typealias)
- `ClerkContracts.API.Users` (typealias)
- `ClerkContracts.API.WaitlistEntries` (typealias)
- `ClerkContracts.API.Webhooks` (typealias)

### Clerk_Contracts_1

- `ClerkContracts1` (enum)
- `ClerkContracts1.ActorTokens` (struct)
- `ClerkContracts1.ActorTokens.Interface` (protocol)
- `ClerkContracts1.ActorTokens.Request` (enum)
- `ClerkContracts1.ActorTokens.Request.Create` (struct)
- `ClerkContracts1.ActorTokens.Request.Create.Actor` (struct)
- `ClerkContracts1.AllowlistIdentifiers` (struct)
- `ClerkContracts1.AllowlistIdentifiers.Interface` (protocol)
- `ClerkContracts1.AllowlistIdentifiers.Request` (enum)
- `ClerkContracts1.AllowlistIdentifiers.Request.Create` (struct)
- `ClerkContracts1.AllowlistIdentifiers.Request.ListQuery` (struct)
- `ClerkContracts1.BetaFeatures` (struct)
- `ClerkContracts1.BetaFeatures.Domain` (struct)
- `ClerkContracts1.BetaFeatures.Domain.Interface` (protocol)
- `ClerkContracts1.BetaFeatures.Domain.Request` (enum)
- `ClerkContracts1.BetaFeatures.Domain.Request.Update` (struct)
- `ClerkContracts1.BetaFeatures.InstanceSettings` (struct)
- `ClerkContracts1.BetaFeatures.InstanceSettings.Interface` (protocol)
- `ClerkContracts1.BetaFeatures.InstanceSettings.Reply` (enum)
- `ClerkContracts1.BetaFeatures.InstanceSettings.Reply.Update` (struct)
- `ClerkContracts1.BetaFeatures.InstanceSettings.Request` (enum)
- `ClerkContracts1.BetaFeatures.InstanceSettings.Request.Update` (struct)
- `ClerkContracts1.BetaFeatures.Interface` (protocol)
- `ClerkContracts1.BlocklistIdentifiers` (struct)
- `ClerkContracts1.BlocklistIdentifiers.Interface` (protocol)
- `ClerkContracts1.BlocklistIdentifiers.Request` (enum)
- `ClerkContracts1.BlocklistIdentifiers.Request.Create` (struct)
- `ClerkContracts1.Clients` (struct)
- `ClerkContracts1.Clients.Interface` (protocol)
- `ClerkContracts1.Clients.Request` (enum)
- `ClerkContracts1.Clients.Request.ListQuery` (struct)
- `ClerkContracts1.Clients.Verify` (struct)
- `ClerkContracts1.Clients.Verify.Interface` (protocol)
- `ClerkContracts1.Clients.Verify.Request` (enum)
- `ClerkContracts1.Clients.Verify.Request.Create` (struct)
- `ClerkContracts1.Domains` (struct)
- `ClerkContracts1.Domains.Interface` (protocol)
- `ClerkContracts1.Domains.Request` (enum)
- `ClerkContracts1.Domains.Request.Create` (struct)
- `ClerkContracts1.Domains.Request.Update` (struct)
- `ClerkContracts1.EmailAddresses` (struct)
- `ClerkContracts1.EmailAddresses.Interface` (protocol)
- `ClerkContracts1.EmailAddresses.Reply` (enum)
- `ClerkContracts1.EmailAddresses.Reply.AttemptVerification` (struct)
- `ClerkContracts1.EmailAddresses.Reply.PrepareVerification` (struct)
- `ClerkContracts1.EmailAddresses.Request` (enum)
- `ClerkContracts1.EmailAddresses.Request.AttemptVerification` (struct)
- `ClerkContracts1.EmailAddresses.Request.Create` (struct)
- `ClerkContracts1.EmailAddresses.Request.Update` (struct)
- `ClerkContracts1.Instance` (struct)
- `ClerkContracts1.Instance.ChangeDomain` (struct)
- `ClerkContracts1.Instance.ChangeDomain.Interface` (protocol)
- `ClerkContracts1.Instance.ChangeDomain.Request` (enum)
- `ClerkContracts1.Instance.ChangeDomain.Request.Create` (struct)
- `ClerkContracts1.Instance.Communication` (struct)
- `ClerkContracts1.Instance.Communication.Interface` (protocol)
- `ClerkContracts1.Instance.Communication.Request` (enum)
- `ClerkContracts1.Instance.Communication.Request.Update` (struct)
- `ClerkContracts1.Instance.Interface` (protocol)
- `ClerkContracts1.Instance.OauthApplicationSettings` (struct)
- `ClerkContracts1.Instance.OauthApplicationSettings.Interface` (protocol)
- `ClerkContracts1.Instance.OauthApplicationSettings.Request` (enum)
- `ClerkContracts1.Instance.OauthApplicationSettings.Request.Update` (struct)
- `ClerkContracts1.Instance.OrganizationSettings` (struct)
- `ClerkContracts1.Instance.OrganizationSettings.Interface` (protocol)
- `ClerkContracts1.Instance.OrganizationSettings.Request` (enum)
- `ClerkContracts1.Instance.OrganizationSettings.Request.Update` (struct)
- `ClerkContracts1.Instance.Protect` (struct)
- `ClerkContracts1.Instance.Protect.Interface` (protocol)
- `ClerkContracts1.Instance.Protect.Request` (enum)
- `ClerkContracts1.Instance.Protect.Request.Update` (struct)
- `ClerkContracts1.Instance.Request` (enum)
- `ClerkContracts1.Instance.Request.Update` (struct)
- `ClerkContracts1.Instance.Request.Update.PreferredSignInStrategyWhenPasswordRequired` (enum)
- `ClerkContracts1.Instance.Restrictions` (struct)
- `ClerkContracts1.Instance.Restrictions.Interface` (protocol)
- `ClerkContracts1.Instance.Restrictions.Request` (enum)
- `ClerkContracts1.Instance.Restrictions.Request.Update` (struct)
- `ClerkContracts1.Invitations` (struct)
- `ClerkContracts1.Invitations.Bulk` (struct)
- `ClerkContracts1.Invitations.Bulk.Interface` (protocol)
- `ClerkContracts1.Invitations.Bulk.Request` (enum)
- `ClerkContracts1.Invitations.Bulk.Request.CreateBody` (struct)
- `ClerkContracts1.Invitations.Bulk.Request.CreateBody.TemplateSlug` (enum)
- `ClerkContracts1.Invitations.Interface` (protocol)
- `ClerkContracts1.Invitations.Reply` (enum)
- `ClerkContracts1.Invitations.Reply.Revoke` (struct)
- `ClerkContracts1.Invitations.Reply.Revoke.Object` (enum)
- `ClerkContracts1.Invitations.Reply.Revoke.Status` (enum)
- `ClerkContracts1.Invitations.Request` (enum)
- `ClerkContracts1.Invitations.Request.Create` (struct)
- `ClerkContracts1.Invitations.Request.Create.TemplateSlug` (enum)
- `ClerkContracts1.Invitations.Request.ListQuery` (struct)
- `ClerkContracts1.Invitations.Request.ListQuery.Status` (enum)
- `ClerkContracts1.Jwks` (struct)
- `ClerkContracts1.Jwks.Interface` (protocol)
- `ClerkContracts1.JwtTemplates` (struct)
- `ClerkContracts1.JwtTemplates.Interface` (protocol)
- `ClerkContracts1.JwtTemplates.Request` (enum)
- `ClerkContracts1.JwtTemplates.Request.Create` (struct)
- `ClerkContracts1.JwtTemplates.Request.ListQuery` (struct)
- `ClerkContracts1.JwtTemplates.Request.Update` (struct)
- `ClerkContracts1.Machines` (struct)
- `ClerkContracts1.Machines.Interface` (protocol)
- `ClerkContracts1.Machines.Reply` (enum)
- `ClerkContracts1.Machines.Reply.Create` (struct)
- `ClerkContracts1.Machines.Reply.Create.Object` (enum)
- `ClerkContracts1.Machines.Reply.Delete` (struct)
- `ClerkContracts1.Machines.Reply.Delete.Deleted` (enum)
- `ClerkContracts1.Machines.Reply.Delete.Object` (enum)
- `ClerkContracts1.Machines.Reply.List` (struct)
- `ClerkContracts1.Machines.Request` (enum)
- `ClerkContracts1.Machines.Request.Create` (struct)
- `ClerkContracts1.Machines.Request.ListQuery` (struct)
- `ClerkContracts1.Machines.Request.Update` (struct)
- `ClerkContracts1.Machines.Scopes` (struct)
- `ClerkContracts1.Machines.Scopes.Interface` (protocol)
- `ClerkContracts1.Machines.Scopes.Reply` (enum)
- `ClerkContracts1.Machines.Scopes.Reply.Delete` (struct)
- `ClerkContracts1.Machines.Scopes.Reply.Delete.Deleted` (enum)
- `ClerkContracts1.Machines.Scopes.Reply.Delete.Object` (enum)
- `ClerkContracts1.Machines.Scopes.Request` (enum)
- `ClerkContracts1.Machines.Scopes.Request.Create` (struct)
- `ClerkContracts1.Machines.SecretKey` (struct)
- `ClerkContracts1.Machines.SecretKey.Interface` (protocol)
- `ClerkContracts1.Machines.SecretKey.Reply` (enum)
- `ClerkContracts1.Machines.SecretKey.Reply.Get` (struct)
- `ClerkContracts1.Machines.SecretKey.Reply.Get.Object` (enum)
- `ClerkContracts1.Machines.SecretKey.Rotate` (struct)
- `ClerkContracts1.Machines.SecretKey.Rotate.Interface` (protocol)
- `ClerkContracts1.Machines.SecretKey.Rotate.Reply` (enum)
- `ClerkContracts1.Machines.SecretKey.Rotate.Reply.Create` (struct)
- `ClerkContracts1.Machines.SecretKey.Rotate.Reply.Create.Object` (enum)
- `ClerkContracts1.Machines.SecretKey.Rotate.Request` (enum)
- `ClerkContracts1.Machines.SecretKey.Rotate.Request.Create` (struct)
- `ClerkContracts1.OrganizationInvitations` (struct)
- `ClerkContracts1.OrganizationInvitations.Interface` (protocol)
- `ClerkContracts1.OrganizationInvitations.Request` (enum)
- `ClerkContracts1.OrganizationInvitations.Request.ListQuery` (struct)
- `ClerkContracts1.OrganizationInvitations.Request.ListQuery.Status` (enum)
- `ClerkContracts1.Organizations` (struct)
- `ClerkContracts1.Organizations.Billing` (struct)
- `ClerkContracts1.Organizations.Billing.Credits` (struct)
- `ClerkContracts1.Organizations.Billing.Credits.Interface` (protocol)
- `ClerkContracts1.Organizations.Billing.Credits.Request` (enum)
- `ClerkContracts1.Organizations.Billing.Credits.Request.Create` (struct)
- `ClerkContracts1.Organizations.Billing.Credits.Request.Create.Action` (enum)
- `ClerkContracts1.Organizations.Billing.Interface` (protocol)
- `ClerkContracts1.Organizations.Billing.Subscription` (struct)
- `ClerkContracts1.Organizations.Billing.Subscription.Interface` (protocol)
- `ClerkContracts1.Organizations.Domains` (struct)
- `ClerkContracts1.Organizations.Domains.Interface` (protocol)
- `ClerkContracts1.Organizations.Domains.Request` (enum)
- `ClerkContracts1.Organizations.Domains.Request.Create` (struct)
- `ClerkContracts1.Organizations.Domains.Request.ListQuery` (struct)
- `ClerkContracts1.Organizations.Domains.Request.Update` (struct)
- `ClerkContracts1.Organizations.Interface` (protocol)
- `ClerkContracts1.Organizations.Invitations` (struct)
- `ClerkContracts1.Organizations.Invitations.Bulk` (struct)
- `ClerkContracts1.Organizations.Invitations.Bulk.Interface` (protocol)
- `ClerkContracts1.Organizations.Invitations.Bulk.Request` (enum)
- `ClerkContracts1.Organizations.Invitations.Bulk.Request.CreateBody` (struct)
- `ClerkContracts1.Organizations.Invitations.Interface` (protocol)
- `ClerkContracts1.Organizations.Invitations.Pending` (struct)
- `ClerkContracts1.Organizations.Invitations.Pending.Interface` (protocol)
- `ClerkContracts1.Organizations.Invitations.Pending.Request` (enum)
- `ClerkContracts1.Organizations.Invitations.Pending.Request.ListQuery` (struct)
- `ClerkContracts1.Organizations.Invitations.Request` (enum)
- `ClerkContracts1.Organizations.Invitations.Request.Create` (struct)
- `ClerkContracts1.Organizations.Invitations.Request.ListQuery` (struct)
- `ClerkContracts1.Organizations.Invitations.Request.ListQuery.Status` (enum)
- `ClerkContracts1.Organizations.Invitations.Request.Revoke` (struct)
- `ClerkContracts1.Organizations.Logo` (struct)
- `ClerkContracts1.Organizations.Logo.Interface` (protocol)
- `ClerkContracts1.Organizations.Logo.Request` (enum)
- `ClerkContracts1.Organizations.Logo.Request.Replace` (struct)
- `ClerkContracts1.Organizations.Logo.Request.Replace.Values` (struct)
- `ClerkContracts1.Organizations.Memberships` (struct)
- `ClerkContracts1.Organizations.Memberships.Interface` (protocol)
- `ClerkContracts1.Organizations.Memberships.Metadata` (struct)
- `ClerkContracts1.Organizations.Memberships.Metadata.Interface` (protocol)
- `ClerkContracts1.Organizations.Memberships.Metadata.Request` (enum)
- `ClerkContracts1.Organizations.Memberships.Metadata.Request.Update` (struct)
- `ClerkContracts1.Organizations.Memberships.Request` (enum)
- `ClerkContracts1.Organizations.Memberships.Request.Create` (struct)
- `ClerkContracts1.Organizations.Memberships.Request.ListQuery` (struct)
- `ClerkContracts1.Organizations.Memberships.Request.Update` (struct)
- `ClerkContracts1.Organizations.Metadata` (struct)
- `ClerkContracts1.Organizations.Metadata.Interface` (protocol)
- `ClerkContracts1.Organizations.Metadata.Request` (enum)
- `ClerkContracts1.Organizations.Metadata.Request.Replace` (struct)
- `ClerkContracts1.Organizations.Metadata.Request.Update` (struct)
- `ClerkContracts1.Organizations.Reply` (enum)
- `ClerkContracts1.Organizations.Reply.List` (enum)
- `ClerkContracts1.Organizations.Request` (enum)
- `ClerkContracts1.Organizations.Request.Create` (struct)
- `ClerkContracts1.Organizations.Request.GetQuery` (struct)
- `ClerkContracts1.Organizations.Request.ListQuery` (struct)
- `ClerkContracts1.Organizations.Request.ListQuery.Pagination` (enum)
- `ClerkContracts1.Organizations.Request.Update` (struct)
- `ClerkContracts1.PhoneNumbers` (struct)
- `ClerkContracts1.PhoneNumbers.Interface` (protocol)
- `ClerkContracts1.PhoneNumbers.Reply` (enum)
- `ClerkContracts1.PhoneNumbers.Reply.AttemptVerification` (struct)
- `ClerkContracts1.PhoneNumbers.Reply.PrepareVerification` (struct)
- `ClerkContracts1.PhoneNumbers.Request` (enum)
- `ClerkContracts1.PhoneNumbers.Request.AttemptVerification` (struct)
- `ClerkContracts1.PhoneNumbers.Request.Create` (struct)
- `ClerkContracts1.PhoneNumbers.Request.Update` (struct)
- `ClerkContracts1.Public` (struct)
- `ClerkContracts1.Public.Interface` (protocol)
- `ClerkContracts1.Public.Interstitial` (struct)
- `ClerkContracts1.Public.Interstitial.Interface` (protocol)
- `ClerkContracts1.Public.Interstitial.Request` (enum)
- `ClerkContracts1.Public.Interstitial.Request.GetQuery` (struct)
- `ClerkContracts1.Sessions` (struct)
- `ClerkContracts1.Sessions.Interface` (protocol)
- `ClerkContracts1.Sessions.Request` (enum)
- `ClerkContracts1.Sessions.Request.Create` (struct)
- `ClerkContracts1.Sessions.Request.ListQuery` (struct)
- `ClerkContracts1.Sessions.Request.ListQuery.Status` (enum)
- `ClerkContracts1.Sessions.Request.Refresh` (struct)
- `ClerkContracts1.Sessions.Request.Refresh.Format` (enum)
- `ClerkContracts1.Sessions.Request.Revoke` (struct)
- `ClerkContracts1.Sessions.Request.Update` (struct)
- `ClerkContracts1.Sessions.Reverifications` (struct)
- `ClerkContracts1.Sessions.Reverifications.Interface` (protocol)
- `ClerkContracts1.Sessions.Tokens` (struct)
- `ClerkContracts1.Sessions.Tokens.Interface` (protocol)
- `ClerkContracts1.Sessions.Tokens.Reply` (enum)
- `ClerkContracts1.Sessions.Tokens.Reply.CreateSessionIdRequest` (struct)
- `ClerkContracts1.Sessions.Tokens.Reply.CreateSessionIdTemplateName` (struct)
- `ClerkContracts1.Sessions.Tokens.Request` (enum)
- `ClerkContracts1.Sessions.Tokens.Request.CreateSessionIdRequest` (struct)
- `ClerkContracts1.Sessions.Tokens.Request.CreateSessionIdTemplateName` (struct)
- `ClerkContracts1.Templates` (struct)
- `ClerkContracts1.Templates.Interface` (protocol)
- `ClerkContracts1.Templates.Request` (enum)
- `ClerkContracts1.Templates.Request.ListQuery` (struct)
- `ClerkContracts1.Templates.Request.Preview` (struct)
- `ClerkContracts1.Templates.Request.ToggleDelivery` (struct)
- `ClerkContracts1.Templates.Request.Upsert` (struct)
- `ClerkContracts1.Users` (struct)
- `ClerkContracts1.Users.BackupCode` (struct)
- `ClerkContracts1.Users.BackupCode.Interface` (protocol)
- `ClerkContracts1.Users.BackupCode.Reply` (enum)
- `ClerkContracts1.Users.BackupCode.Reply.Delete` (struct)
- `ClerkContracts1.Users.Ban` (struct)
- `ClerkContracts1.Users.Ban.Interface` (protocol)
- `ClerkContracts1.Users.Ban.Request` (enum)
- `ClerkContracts1.Users.Ban.Request.Create` (struct)
- `ClerkContracts1.Users.Billing` (struct)
- `ClerkContracts1.Users.Billing.Credits` (struct)
- `ClerkContracts1.Users.Billing.Credits.Interface` (protocol)
- `ClerkContracts1.Users.Billing.Credits.Request` (enum)
- `ClerkContracts1.Users.Billing.Credits.Request.Create` (struct)
- `ClerkContracts1.Users.Billing.Credits.Request.Create.Action` (enum)
- `ClerkContracts1.Users.Billing.Interface` (protocol)
- `ClerkContracts1.Users.Billing.Subscription` (struct)
- `ClerkContracts1.Users.Billing.Subscription.Interface` (protocol)
- `ClerkContracts1.Users.BiometricCredentials` (struct)
- `ClerkContracts1.Users.BiometricCredentials.Interface` (protocol)
- `ClerkContracts1.Users.BiometricCredentials.Reply` (enum)
- `ClerkContracts1.Users.BiometricCredentials.Reply.List` (struct)
- `ClerkContracts1.Users.Count` (struct)
- `ClerkContracts1.Users.Count.Interface` (protocol)
- `ClerkContracts1.Users.Count.Request` (enum)
- `ClerkContracts1.Users.Count.Request.GetQuery` (struct)
- `ClerkContracts1.Users.EmailAddress` (struct)
- `ClerkContracts1.Users.EmailAddress.Interface` (protocol)
- `ClerkContracts1.Users.EmailAddress.Request` (enum)
- `ClerkContracts1.Users.EmailAddress.Request.Replace` (struct)
- `ClerkContracts1.Users.EmailAddress.Request.Replace.IdentificationStatus` (enum)
- `ClerkContracts1.Users.ExternalAccounts` (struct)
- `ClerkContracts1.Users.ExternalAccounts.Interface` (protocol)
- `ClerkContracts1.Users.Interface` (protocol)
- `ClerkContracts1.Users.Metadata` (struct)
- `ClerkContracts1.Users.Metadata.Interface` (protocol)
- `ClerkContracts1.Users.Metadata.Request` (enum)
- `ClerkContracts1.Users.Metadata.Request.Replace` (struct)
- `ClerkContracts1.Users.Metadata.Request.Update` (struct)
- `ClerkContracts1.Users.Mfa` (struct)
- `ClerkContracts1.Users.Mfa.Interface` (protocol)
- `ClerkContracts1.Users.Mfa.Reply` (enum)
- `ClerkContracts1.Users.Mfa.Reply.Delete` (struct)
- `ClerkContracts1.Users.OauthAccessTokens` (struct)
- `ClerkContracts1.Users.OauthAccessTokens.Interface` (protocol)
- `ClerkContracts1.Users.OauthAccessTokens.Reply` (enum)
- `ClerkContracts1.Users.OauthAccessTokens.Reply.List` (struct)
- `ClerkContracts1.Users.OauthAccessTokens.Reply.List.Object` (enum)
- `ClerkContracts1.Users.OauthAccessTokens.Request` (enum)
- `ClerkContracts1.Users.OauthAccessTokens.Request.ListQuery` (struct)
- `ClerkContracts1.Users.OrganizationInvitations` (struct)
- `ClerkContracts1.Users.OrganizationInvitations.Interface` (protocol)
- `ClerkContracts1.Users.OrganizationInvitations.Request` (enum)
- `ClerkContracts1.Users.OrganizationInvitations.Request.ListQuery` (struct)
- `ClerkContracts1.Users.OrganizationInvitations.Request.ListQuery.Status` (enum)
- `ClerkContracts1.Users.OrganizationMemberships` (struct)
- `ClerkContracts1.Users.OrganizationMemberships.Interface` (protocol)
- `ClerkContracts1.Users.OrganizationMemberships.Request` (enum)
- `ClerkContracts1.Users.OrganizationMemberships.Request.ListQuery` (struct)
- `ClerkContracts1.Users.Passkeys` (struct)
- `ClerkContracts1.Users.Passkeys.Interface` (protocol)
- `ClerkContracts1.Users.Password` (struct)
- `ClerkContracts1.Users.Password.Interface` (protocol)
- `ClerkContracts1.Users.Password.SetCompromised` (struct)
- `ClerkContracts1.Users.Password.SetCompromised.Interface` (protocol)
- `ClerkContracts1.Users.Password.SetCompromised.Request` (enum)
- `ClerkContracts1.Users.Password.SetCompromised.Request.Create` (struct)
- `ClerkContracts1.Users.Password.UnsetCompromised` (struct)
- `ClerkContracts1.Users.Password.UnsetCompromised.Interface` (protocol)
- `ClerkContracts1.Users.PhoneNumber` (struct)
- `ClerkContracts1.Users.PhoneNumber.Interface` (protocol)
- `ClerkContracts1.Users.PhoneNumber.Request` (enum)
- `ClerkContracts1.Users.PhoneNumber.Request.Replace` (struct)
- `ClerkContracts1.Users.PhoneNumber.Request.Replace.IdentificationStatus` (enum)
- `ClerkContracts1.Users.ProfileImage` (struct)
- `ClerkContracts1.Users.ProfileImage.Interface` (protocol)
- `ClerkContracts1.Users.ProfileImage.Request` (enum)
- `ClerkContracts1.Users.ProfileImage.Request.Create` (struct)
- `ClerkContracts1.Users.ProfileImage.Request.Create.Values` (struct)
- `ClerkContracts1.Users.Reply` (enum)
- `ClerkContracts1.Users.Reply.List` (enum)
- `ClerkContracts1.Users.Reply.Merge` (struct)
- `ClerkContracts1.Users.Reply.VerifyPassword` (struct)
- `ClerkContracts1.Users.Reply.VerifyTotp` (struct)
- `ClerkContracts1.Users.Reply.VerifyTotp.CodeType` (enum)
- `ClerkContracts1.Users.Request` (enum)
- `ClerkContracts1.Users.Request.Create` (struct)
- `ClerkContracts1.Users.Request.Create.EmailAddressIdentificationStatus` (enum)
- `ClerkContracts1.Users.Request.Create.PhoneNumberIdentificationStatus` (enum)
- `ClerkContracts1.Users.Request.GetQuery` (struct)
- `ClerkContracts1.Users.Request.ListQuery` (struct)
- `ClerkContracts1.Users.Request.ListQuery.Pagination` (enum)
- `ClerkContracts1.Users.Request.ListQuery.RemainingCount` (enum)
- `ClerkContracts1.Users.Request.Merge` (struct)
- `ClerkContracts1.Users.Request.RemovePassword` (struct)
- `ClerkContracts1.Users.Request.Update` (struct)
- `ClerkContracts1.Users.Request.VerifyPassword` (struct)
- `ClerkContracts1.Users.Request.VerifyTotp` (struct)
- `ClerkContracts1.Users.Totp` (struct)
- `ClerkContracts1.Users.Totp.Interface` (protocol)
- `ClerkContracts1.Users.Totp.Reply` (enum)
- `ClerkContracts1.Users.Totp.Reply.Delete` (struct)
- `ClerkContracts1.Users.TrustedDevices` (struct)
- `ClerkContracts1.Users.TrustedDevices.Interface` (protocol)
- `ClerkContracts1.Users.TrustedDevices.Reply` (enum)
- `ClerkContracts1.Users.TrustedDevices.Reply.List` (struct)
- `ClerkContracts1.Users.Unban` (struct)
- `ClerkContracts1.Users.Unban.Interface` (protocol)
- `ClerkContracts1.Users.Unban.Request` (enum)
- `ClerkContracts1.Users.Unban.Request.Create` (struct)
- `ClerkContracts1.Users.Web3Wallets` (struct)
- `ClerkContracts1.Users.Web3Wallets.Interface` (protocol)
- `ClerkContracts1.Webhooks` (struct)
- `ClerkContracts1.Webhooks.Interface` (protocol)
- `ClerkContracts1.Webhooks.Svix` (struct)
- `ClerkContracts1.Webhooks.Svix.Interface` (protocol)
- `ClerkContracts1.Webhooks.SvixUrl` (struct)
- `ClerkContracts1.Webhooks.SvixUrl.Interface` (protocol)

### Clerk_Contracts_2

- `ClerkContracts2` (enum)
- `ClerkContracts2.AdminPortalLinkTokens` (struct)
- `ClerkContracts2.AdminPortalLinkTokens.Interface` (protocol)
- `ClerkContracts2.AdminPortalLinkTokens.Reply` (enum)
- `ClerkContracts2.AdminPortalLinkTokens.Reply.Create` (struct)
- `ClerkContracts2.AdminPortalLinkTokens.Reply.Create.Object` (enum)
- `ClerkContracts2.AdminPortalLinkTokens.Reply.Revoke` (struct)
- `ClerkContracts2.AdminPortalLinkTokens.Reply.Revoke.Object` (enum)
- `ClerkContracts2.AdminPortalLinkTokens.Request` (enum)
- `ClerkContracts2.AdminPortalLinkTokens.Request.Create` (struct)
- `ClerkContracts2.AdminPortalLinkTokens.Request.Revoke` (struct)
- `ClerkContracts2.Agents` (struct)
- `ClerkContracts2.Agents.Interface` (protocol)
- `ClerkContracts2.Agents.Tasks` (struct)
- `ClerkContracts2.Agents.Tasks.Interface` (protocol)
- `ClerkContracts2.Agents.Tasks.Request` (enum)
- `ClerkContracts2.Agents.Tasks.Request.Create` (struct)
- `ClerkContracts2.Agents.Tasks.Request.Create.OnBehalfOf` (struct)
- `ClerkContracts2.Agents.Tasks.Request.Create.Permissions` (enum)
- `ClerkContracts2.ApiKeys` (struct)
- `ClerkContracts2.ApiKeys.Interface` (protocol)
- `ClerkContracts2.ApiKeys.Reply` (enum)
- `ClerkContracts2.ApiKeys.Reply.Create` (struct)
- `ClerkContracts2.ApiKeys.Reply.Create.Object` (enum)
- `ClerkContracts2.ApiKeys.Reply.Delete` (struct)
- `ClerkContracts2.ApiKeys.Reply.Delete.Deleted` (enum)
- `ClerkContracts2.ApiKeys.Reply.Delete.Object` (enum)
- `ClerkContracts2.ApiKeys.Reply.Get` (struct)
- `ClerkContracts2.ApiKeys.Reply.Get.Object` (enum)
- `ClerkContracts2.ApiKeys.Reply.List` (struct)
- `ClerkContracts2.ApiKeys.Reply.List.Data` (struct)
- `ClerkContracts2.ApiKeys.Reply.List.Data.Object` (enum)
- `ClerkContracts2.ApiKeys.Reply.Revoke` (struct)
- `ClerkContracts2.ApiKeys.Reply.Revoke.Object` (enum)
- `ClerkContracts2.ApiKeys.Reply.Update` (struct)
- `ClerkContracts2.ApiKeys.Reply.Update.Object` (enum)
- `ClerkContracts2.ApiKeys.Request` (enum)
- `ClerkContracts2.ApiKeys.Request.Create` (struct)
- `ClerkContracts2.ApiKeys.Request.ListQuery` (struct)
- `ClerkContracts2.ApiKeys.Request.ListQuery.IncludeInvalid` (enum)
- `ClerkContracts2.ApiKeys.Request.Revoke` (struct)
- `ClerkContracts2.ApiKeys.Request.Update` (struct)
- `ClerkContracts2.ApiKeys.Secret` (struct)
- `ClerkContracts2.ApiKeys.Secret.Interface` (protocol)
- `ClerkContracts2.ApiKeys.Secret.Reply` (enum)
- `ClerkContracts2.ApiKeys.Secret.Reply.Get` (struct)
- `ClerkContracts2.ApiKeys.Verify` (struct)
- `ClerkContracts2.ApiKeys.Verify.Interface` (protocol)
- `ClerkContracts2.ApiKeys.Verify.Reply` (enum)
- `ClerkContracts2.ApiKeys.Verify.Reply.Create` (struct)
- `ClerkContracts2.ApiKeys.Verify.Reply.Create.Object` (enum)
- `ClerkContracts2.ApiKeys.Verify.Request` (enum)
- `ClerkContracts2.ApiKeys.Verify.Request.Create` (struct)
- `ClerkContracts2.Billing` (struct)
- `ClerkContracts2.Billing.Interface` (protocol)
- `ClerkContracts2.Billing.Plans` (struct)
- `ClerkContracts2.Billing.Plans.Interface` (protocol)
- `ClerkContracts2.Billing.Plans.Request` (enum)
- `ClerkContracts2.Billing.Plans.Request.ListQuery` (struct)
- `ClerkContracts2.Billing.Plans.Request.ListQuery.PayerType` (enum)
- `ClerkContracts2.Billing.Prices` (struct)
- `ClerkContracts2.Billing.Prices.Interface` (protocol)
- `ClerkContracts2.Billing.Prices.Request` (enum)
- `ClerkContracts2.Billing.Prices.Request.Create` (struct)
- `ClerkContracts2.Billing.Prices.Request.Create.SupportedBillingPeriods` (enum)
- `ClerkContracts2.Billing.Prices.Request.ListQuery` (struct)
- `ClerkContracts2.Billing.Statements` (struct)
- `ClerkContracts2.Billing.Statements.Interface` (protocol)
- `ClerkContracts2.Billing.Statements.PaymentAttempts` (struct)
- `ClerkContracts2.Billing.Statements.PaymentAttempts.Interface` (protocol)
- `ClerkContracts2.Billing.Statements.PaymentAttempts.Request` (enum)
- `ClerkContracts2.Billing.Statements.PaymentAttempts.Request.ListQuery` (struct)
- `ClerkContracts2.Billing.Statements.Request` (enum)
- `ClerkContracts2.Billing.Statements.Request.ListQuery` (struct)
- `ClerkContracts2.Billing.SubscriptionItems` (struct)
- `ClerkContracts2.Billing.SubscriptionItems.Discounts` (struct)
- `ClerkContracts2.Billing.SubscriptionItems.Discounts.Interface` (protocol)
- `ClerkContracts2.Billing.SubscriptionItems.Discounts.Request` (enum)
- `ClerkContracts2.Billing.SubscriptionItems.Discounts.Request.Create` (struct)
- `ClerkContracts2.Billing.SubscriptionItems.Interface` (protocol)
- `ClerkContracts2.Billing.SubscriptionItems.Request` (enum)
- `ClerkContracts2.Billing.SubscriptionItems.Request.CancelQuery` (struct)
- `ClerkContracts2.Billing.SubscriptionItems.Request.ExtendFreeTrial` (struct)
- `ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery` (struct)
- `ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery.PayerType` (enum)
- `ClerkContracts2.Billing.SubscriptionItems.Request.ListQuery.Status` (enum)
- `ClerkContracts2.Billing.SubscriptionItems.Request.PriceTransition` (struct)
- `ClerkContracts2.Directories` (struct)
- `ClerkContracts2.Directories.GroupRoleMappings` (struct)
- `ClerkContracts2.Directories.GroupRoleMappings.Interface` (protocol)
- `ClerkContracts2.Directories.GroupRoleMappings.Reply` (enum)
- `ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete` (struct)
- `ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete.Deleted` (enum)
- `ClerkContracts2.Directories.GroupRoleMappings.Reply.Delete.Object` (enum)
- `ClerkContracts2.Directories.GroupRoleMappings.Reply.List` (struct)
- `ClerkContracts2.Directories.GroupRoleMappings.Reply.Replace` (struct)
- `ClerkContracts2.Directories.GroupRoleMappings.Request` (enum)
- `ClerkContracts2.Directories.GroupRoleMappings.Request.Create` (struct)
- `ClerkContracts2.Directories.GroupRoleMappings.Request.Replace` (struct)
- `ClerkContracts2.Directories.GroupRoleMappings.Request.Replace.Mappings` (struct)
- `ClerkContracts2.Directories.Groups` (struct)
- `ClerkContracts2.Directories.Groups.Interface` (protocol)
- `ClerkContracts2.Directories.Groups.Members` (struct)
- `ClerkContracts2.Directories.Groups.Members.Interface` (protocol)
- `ClerkContracts2.Directories.Groups.Members.Reply` (enum)
- `ClerkContracts2.Directories.Groups.Members.Reply.List` (struct)
- `ClerkContracts2.Directories.Groups.Members.Reply.List.Cursor` (struct)
- `ClerkContracts2.Directories.Groups.Members.Request` (enum)
- `ClerkContracts2.Directories.Groups.Members.Request.ListQuery` (struct)
- `ClerkContracts2.Directories.Groups.Reply` (enum)
- `ClerkContracts2.Directories.Groups.Reply.List` (struct)
- `ClerkContracts2.Directories.Groups.Reply.List.Cursor` (struct)
- `ClerkContracts2.Directories.Groups.Request` (enum)
- `ClerkContracts2.Directories.Groups.Request.ListQuery` (struct)
- `ClerkContracts2.Directories.Interface` (protocol)
- `ClerkContracts2.Directories.Reply` (enum)
- `ClerkContracts2.Directories.Reply.List` (struct)
- `ClerkContracts2.Directories.Request` (enum)
- `ClerkContracts2.Directories.Request.Create` (struct)
- `ClerkContracts2.Directories.Request.Create.GroupRoleMappings` (struct)
- `ClerkContracts2.Directories.Request.ListQuery` (struct)
- `ClerkContracts2.Directories.Request.Update` (struct)
- `ClerkContracts2.Directories.Request.Update.CustomAttributes` (struct)
- `ClerkContracts2.EnterpriseConnections` (struct)
- `ClerkContracts2.EnterpriseConnections.Interface` (protocol)
- `ClerkContracts2.EnterpriseConnections.Request` (enum)
- `ClerkContracts2.EnterpriseConnections.Request.Create` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Create.CustomAttributes` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Create.Oidc` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Create.Provider` (enum)
- `ClerkContracts2.EnterpriseConnections.Request.Create.Saml` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Create.Saml.AttributeMapping` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Create.Saml.LoginHint` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Create.Saml.LoginHint.Mode` (enum)
- `ClerkContracts2.EnterpriseConnections.Request.ListQuery` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Update` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Update.CustomAttributes` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Update.Oidc` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Update.Saml` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Update.Saml.AttributeMapping` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Update.Saml.LoginHint` (struct)
- `ClerkContracts2.EnterpriseConnections.Request.Update.Saml.LoginHint.Mode` (enum)
- `ClerkContracts2.EnterpriseConnections.TestRuns` (struct)
- `ClerkContracts2.EnterpriseConnections.TestRuns.Interface` (protocol)
- `ClerkContracts2.EnterpriseConnections.TestRuns.Request` (enum)
- `ClerkContracts2.EnterpriseConnections.TestRuns.Request.ListQuery` (struct)
- `ClerkContracts2.EnterpriseConnections.TestRuns.Request.ListQuery.Status` (enum)
- `ClerkContracts2.Logs` (struct)
- `ClerkContracts2.Logs.Groups` (struct)
- `ClerkContracts2.Logs.Groups.Events` (struct)
- `ClerkContracts2.Logs.Groups.Events.Interface` (protocol)
- `ClerkContracts2.Logs.Groups.Events.Reply` (enum)
- `ClerkContracts2.Logs.Groups.Events.Reply.List` (struct)
- `ClerkContracts2.Logs.Groups.Events.Reply.List.Cursor` (struct)
- `ClerkContracts2.Logs.Groups.Events.Reply.List.Cursor.NextPageStatus` (enum)
- `ClerkContracts2.Logs.Groups.Events.Reply.List.Data` (enum)
- `ClerkContracts2.Logs.Groups.Events.Request` (enum)
- `ClerkContracts2.Logs.Groups.Events.Request.ListQuery` (struct)
- `ClerkContracts2.Logs.Groups.Interface` (protocol)
- `ClerkContracts2.Logs.Interface` (protocol)
- `ClerkContracts2.Logs.Reply` (enum)
- `ClerkContracts2.Logs.Reply.List` (struct)
- `ClerkContracts2.Logs.Reply.List.Cursor` (struct)
- `ClerkContracts2.Logs.Reply.List.Cursor.NextPageStatus` (enum)
- `ClerkContracts2.Logs.Reply.List.Data` (enum)
- `ClerkContracts2.Logs.Request` (enum)
- `ClerkContracts2.Logs.Request.ListQuery` (struct)
- `ClerkContracts2.Logs.Request.ListQuery.FilterMatch` (enum)
- `ClerkContracts2.Logs.Request.ListQuery.View` (enum)
- `ClerkContracts2.Logs.Schemas` (struct)
- `ClerkContracts2.Logs.Schemas.Interface` (protocol)
- `ClerkContracts2.Logs.Schemas.Request` (enum)
- `ClerkContracts2.Logs.Schemas.Request.GetQuery` (struct)
- `ClerkContracts2.Logs.Types` (struct)
- `ClerkContracts2.Logs.Types.Interface` (protocol)
- `ClerkContracts2.M2mTokens` (struct)
- `ClerkContracts2.M2mTokens.Interface` (protocol)
- `ClerkContracts2.M2mTokens.Reply` (enum)
- `ClerkContracts2.M2mTokens.Reply.Create` (struct)
- `ClerkContracts2.M2mTokens.Reply.Create.Object` (enum)
- `ClerkContracts2.M2mTokens.Reply.List` (struct)
- `ClerkContracts2.M2mTokens.Reply.List.M2mTokens` (struct)
- `ClerkContracts2.M2mTokens.Reply.List.M2mTokens.Object` (enum)
- `ClerkContracts2.M2mTokens.Reply.Revoke` (struct)
- `ClerkContracts2.M2mTokens.Reply.Revoke.Object` (enum)
- `ClerkContracts2.M2mTokens.Request` (enum)
- `ClerkContracts2.M2mTokens.Request.Create` (struct)
- `ClerkContracts2.M2mTokens.Request.Create.TokenFormat` (enum)
- `ClerkContracts2.M2mTokens.Request.ListQuery` (struct)
- `ClerkContracts2.M2mTokens.Request.Revoke` (struct)
- `ClerkContracts2.M2mTokens.Verify` (struct)
- `ClerkContracts2.M2mTokens.Verify.Interface` (protocol)
- `ClerkContracts2.M2mTokens.Verify.Reply` (enum)
- `ClerkContracts2.M2mTokens.Verify.Reply.Create` (struct)
- `ClerkContracts2.M2mTokens.Verify.Reply.Create.Object` (enum)
- `ClerkContracts2.M2mTokens.Verify.Request` (enum)
- `ClerkContracts2.M2mTokens.Verify.Request.Create` (struct)
- `ClerkContracts2.OauthApplications` (struct)
- `ClerkContracts2.OauthApplications.AccessTokens` (struct)
- `ClerkContracts2.OauthApplications.AccessTokens.Interface` (protocol)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify` (struct)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify.Interface` (protocol)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply` (enum)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create` (enum)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.Active` (struct)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.Active.ActiveValue` (enum)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken` (struct)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.Act` (struct)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.Act.ActValue` (struct)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.GrantedOrgs` (struct)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify.Reply.Create.ClerkIdpOauthAccessToken.Object` (enum)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify.Request` (enum)
- `ClerkContracts2.OauthApplications.AccessTokens.Verify.Request.Create` (struct)
- `ClerkContracts2.OauthApplications.Interface` (protocol)
- `ClerkContracts2.OauthApplications.Logo` (struct)
- `ClerkContracts2.OauthApplications.Logo.Interface` (protocol)
- `ClerkContracts2.OauthApplications.Logo.Request` (enum)
- `ClerkContracts2.OauthApplications.Logo.Request.Replace` (struct)
- `ClerkContracts2.OauthApplications.Logo.Request.Replace.Values` (struct)
- `ClerkContracts2.OauthApplications.Request` (enum)
- `ClerkContracts2.OauthApplications.Request.Create` (struct)
- `ClerkContracts2.OauthApplications.Request.ListQuery` (struct)
- `ClerkContracts2.OauthApplications.Request.RevokeToken` (struct)
- `ClerkContracts2.OauthApplications.Request.Update` (struct)
- `ClerkContracts2.OrganizationDomains` (struct)
- `ClerkContracts2.OrganizationDomains.Interface` (protocol)
- `ClerkContracts2.OrganizationDomains.Request` (enum)
- `ClerkContracts2.OrganizationDomains.Request.ListQuery` (struct)
- `ClerkContracts2.OrganizationDomains.Request.ListQuery.Verified` (enum)
- `ClerkContracts2.OrganizationMemberships` (struct)
- `ClerkContracts2.OrganizationMemberships.Interface` (protocol)
- `ClerkContracts2.OrganizationMemberships.Request` (enum)
- `ClerkContracts2.OrganizationMemberships.Request.ListQuery` (struct)
- `ClerkContracts2.OrganizationPermissions` (struct)
- `ClerkContracts2.OrganizationPermissions.Interface` (protocol)
- `ClerkContracts2.OrganizationPermissions.Request` (enum)
- `ClerkContracts2.OrganizationPermissions.Request.Create` (struct)
- `ClerkContracts2.OrganizationPermissions.Request.ListQuery` (struct)
- `ClerkContracts2.OrganizationPermissions.Request.Update` (struct)
- `ClerkContracts2.OrganizationRoles` (struct)
- `ClerkContracts2.OrganizationRoles.Interface` (protocol)
- `ClerkContracts2.OrganizationRoles.Permissions` (struct)
- `ClerkContracts2.OrganizationRoles.Permissions.Interface` (protocol)
- `ClerkContracts2.OrganizationRoles.Request` (enum)
- `ClerkContracts2.OrganizationRoles.Request.Create` (struct)
- `ClerkContracts2.OrganizationRoles.Request.ListQuery` (struct)
- `ClerkContracts2.OrganizationRoles.Request.Update` (struct)
- `ClerkContracts2.ProxyChecks` (struct)
- `ClerkContracts2.ProxyChecks.Interface` (protocol)
- `ClerkContracts2.ProxyChecks.Request` (enum)
- `ClerkContracts2.ProxyChecks.Request.Create` (struct)
- `ClerkContracts2.RedirectUrls` (struct)
- `ClerkContracts2.RedirectUrls.Interface` (protocol)
- `ClerkContracts2.RedirectUrls.Request` (enum)
- `ClerkContracts2.RedirectUrls.Request.Create` (struct)
- `ClerkContracts2.RedirectUrls.Request.ListQuery` (struct)
- `ClerkContracts2.RoleSets` (struct)
- `ClerkContracts2.RoleSets.Interface` (protocol)
- `ClerkContracts2.RoleSets.Request` (enum)
- `ClerkContracts2.RoleSets.Request.Create` (struct)
- `ClerkContracts2.RoleSets.Request.Create.TypeValue` (enum)
- `ClerkContracts2.RoleSets.Request.ListQuery` (struct)
- `ClerkContracts2.RoleSets.Request.Replace` (struct)
- `ClerkContracts2.RoleSets.Request.Update` (struct)
- `ClerkContracts2.RoleSets.Roles` (struct)
- `ClerkContracts2.RoleSets.Roles.Interface` (protocol)
- `ClerkContracts2.RoleSets.Roles.Replace` (struct)
- `ClerkContracts2.RoleSets.Roles.Replace.Interface` (protocol)
- `ClerkContracts2.RoleSets.Roles.Replace.Request` (enum)
- `ClerkContracts2.RoleSets.Roles.Replace.Request.Create` (struct)
- `ClerkContracts2.RoleSets.Roles.Request` (enum)
- `ClerkContracts2.RoleSets.Roles.Request.Add` (struct)
- `ClerkContracts2.SamlConnections` (struct)
- `ClerkContracts2.SamlConnections.Interface` (protocol)
- `ClerkContracts2.SamlConnections.Request` (enum)
- `ClerkContracts2.SamlConnections.Request.Create` (struct)
- `ClerkContracts2.SamlConnections.Request.Create.AttributeMapping` (struct)
- `ClerkContracts2.SamlConnections.Request.Create.LoginHint` (struct)
- `ClerkContracts2.SamlConnections.Request.Create.LoginHint.Mode` (enum)
- `ClerkContracts2.SamlConnections.Request.Create.Provider` (enum)
- `ClerkContracts2.SamlConnections.Request.ListQuery` (struct)
- `ClerkContracts2.SamlConnections.Request.Update` (struct)
- `ClerkContracts2.SamlConnections.Request.Update.AttributeMapping` (struct)
- `ClerkContracts2.SamlConnections.Request.Update.LoginHint` (struct)
- `ClerkContracts2.SamlConnections.Request.Update.LoginHint.Mode` (enum)
- `ClerkContracts2.ScimDirectories` (struct)
- `ClerkContracts2.ScimDirectories.GroupRoleMappings` (struct)
- `ClerkContracts2.ScimDirectories.GroupRoleMappings.Interface` (protocol)
- `ClerkContracts2.ScimDirectories.GroupRoleMappings.Reply` (enum)
- `ClerkContracts2.ScimDirectories.GroupRoleMappings.Reply.Delete` (struct)
- `ClerkContracts2.ScimDirectories.GroupRoleMappings.Reply.Delete.Deleted` (enum)
- `ClerkContracts2.ScimDirectories.GroupRoleMappings.Reply.Delete.Object` (enum)
- `ClerkContracts2.ScimDirectories.GroupRoleMappings.Reply.List` (struct)
- `ClerkContracts2.ScimDirectories.GroupRoleMappings.Reply.Replace` (struct)
- `ClerkContracts2.ScimDirectories.GroupRoleMappings.Request` (enum)
- `ClerkContracts2.ScimDirectories.GroupRoleMappings.Request.Create` (struct)
- `ClerkContracts2.ScimDirectories.GroupRoleMappings.Request.Replace` (struct)
- `ClerkContracts2.ScimDirectories.GroupRoleMappings.Request.Replace.Mappings` (struct)
- `ClerkContracts2.ScimDirectories.Interface` (protocol)
- `ClerkContracts2.ScimDirectories.Reply` (enum)
- `ClerkContracts2.ScimDirectories.Reply.List` (struct)
- `ClerkContracts2.ScimDirectories.Request` (enum)
- `ClerkContracts2.ScimDirectories.Request.Create` (struct)
- `ClerkContracts2.ScimDirectories.Request.Create.GroupRoleMappings` (struct)
- `ClerkContracts2.ScimDirectories.Request.ListQuery` (struct)
- `ClerkContracts2.ScimDirectories.Request.Update` (struct)
- `ClerkContracts2.ScimDirectories.Request.Update.CustomAttributes` (struct)
- `ClerkContracts2.SignInTokens` (struct)
- `ClerkContracts2.SignInTokens.Interface` (protocol)
- `ClerkContracts2.SignInTokens.Request` (enum)
- `ClerkContracts2.SignInTokens.Request.Create` (struct)
- `ClerkContracts2.SignInTokens.Request.Create.SecondFactorVerification` (enum)
- `ClerkContracts2.SignUps` (struct)
- `ClerkContracts2.SignUps.Interface` (protocol)
- `ClerkContracts2.SignUps.Request` (enum)
- `ClerkContracts2.SignUps.Request.Update` (struct)
- `ClerkContracts2.SigningKeys` (struct)
- `ClerkContracts2.SigningKeys.Interface` (protocol)
- `ClerkContracts2.SigningKeys.Request` (enum)
- `ClerkContracts2.SigningKeys.Request.ListQuery` (struct)
- `ClerkContracts2.SsoBypassAllowlistUsers` (struct)
- `ClerkContracts2.SsoBypassAllowlistUsers.Interface` (protocol)
- `ClerkContracts2.SsoBypassAllowlistUsers.Request` (enum)
- `ClerkContracts2.SsoBypassAllowlistUsers.Request.Create` (struct)
- `ClerkContracts2.SsoBypassAllowlistUsers.Request.ListQuery` (struct)
- `ClerkContracts2.TestingTokens` (struct)
- `ClerkContracts2.TestingTokens.Interface` (protocol)
- `ClerkContracts2.WaitlistEntries` (struct)
- `ClerkContracts2.WaitlistEntries.Bulk` (struct)
- `ClerkContracts2.WaitlistEntries.Bulk.Interface` (protocol)
- `ClerkContracts2.WaitlistEntries.Bulk.Request` (enum)
- `ClerkContracts2.WaitlistEntries.Bulk.Request.CreateBody` (struct)
- `ClerkContracts2.WaitlistEntries.Interface` (protocol)
- `ClerkContracts2.WaitlistEntries.Reply` (enum)
- `ClerkContracts2.WaitlistEntries.Reply.List` (struct)
- `ClerkContracts2.WaitlistEntries.Request` (enum)
- `ClerkContracts2.WaitlistEntries.Request.Create` (struct)
- `ClerkContracts2.WaitlistEntries.Request.Invite` (struct)
- `ClerkContracts2.WaitlistEntries.Request.ListQuery` (struct)
- `ClerkContracts2.WaitlistEntries.Request.ListQuery.Status` (enum)

### Clerk_Test_Support

- `ClerkContracts.API.Laws` (enum)

### Clerk_Types

- `Clerk` (enum)
- `Clerk.ActorToken` (struct)
- `Clerk.ActorToken.Object` (enum)
- `Clerk.ActorToken.Status` (enum)
- `Clerk.AgentTask` (struct)
- `Clerk.AgentTask.Object` (enum)
- `Clerk.AllowlistIdentifier` (struct)
- `Clerk.AllowlistIdentifier.IdentifierType` (enum)
- `Clerk.Alternatives` (struct)
- `Clerk.Alternatives.Buffer` (typealias)
- `Clerk.Alternatives.Failure` (typealias)
- `Clerk.Alternatives.Input` (typealias)
- `Clerk.BillingPaymentAttempt` (struct)
- `Clerk.BillingPaymentAttempt.Object` (enum)
- `Clerk.BillingPaymentAttempt.Status` (enum)
- `Clerk.BillingPaymentAttempt.Totals` (struct)
- `Clerk.BillingPaymentAttempt.Totals.Credits` (struct)
- `Clerk.BillingPaymentAttempt.Totals.Credits.Payer` (struct)
- `Clerk.BillingPaymentAttempt.Totals.Credits.Proration` (struct)
- `Clerk.BillingPaymentAttempt.Totals.Discounts` (struct)
- `Clerk.BillingPaymentAttempt.Totals.Discounts.Proration` (struct)
- `Clerk.BillingPlan` (struct)
- `Clerk.BillingPlan.AnnualFee` (struct)
- `Clerk.BillingPlan.AnnualMonthlyFee` (struct)
- `Clerk.BillingPlan.Fee` (struct)
- `Clerk.BillingPlan.Object` (enum)
- `Clerk.BillingPlanFeature` (struct)
- `Clerk.BillingPlanFeature.Object` (enum)
- `Clerk.BillingPriceResponse` (struct)
- `Clerk.BillingPriceResponse.AnnualMonthlyFee` (struct)
- `Clerk.BillingPriceResponse.Fee` (struct)
- `Clerk.BillingPriceResponse.Object` (enum)
- `Clerk.BillingPriceResponse.SupportedBillingPeriods` (enum)
- `Clerk.BillingStatement` (struct)
- `Clerk.BillingStatement.Groups` (struct)
- `Clerk.BillingStatement.Groups.Object` (enum)
- `Clerk.BillingStatement.Object` (enum)
- `Clerk.BillingStatement.Status` (enum)
- `Clerk.BillingStatement.Totals` (struct)
- `Clerk.BillingSubscriptionItem` (struct)
- `Clerk.BillingSubscriptionItem.Amount` (struct)
- `Clerk.BillingSubscriptionItem.Credit` (struct)
- `Clerk.BillingSubscriptionItem.Credit.Amount` (struct)
- `Clerk.BillingSubscriptionItem.LifetimePaid` (struct)
- `Clerk.BillingSubscriptionItem.NextInvoice` (struct)
- `Clerk.BillingSubscriptionItem.NextInvoice.Amount` (struct)
- `Clerk.BillingSubscriptionItem.NextInvoice.Totals` (struct)
- `Clerk.BillingSubscriptionItem.NextInvoice.Totals.Credits` (struct)
- `Clerk.BillingSubscriptionItem.NextInvoice.Totals.Credits.Payer` (struct)
- `Clerk.BillingSubscriptionItem.NextInvoice.Totals.Credits.Proration` (struct)
- `Clerk.BillingSubscriptionItem.NextInvoice.Totals.Discounts` (struct)
- `Clerk.BillingSubscriptionItem.NextInvoice.Totals.Discounts.Proration` (struct)
- `Clerk.BillingSubscriptionItem.NextPayment` (struct)
- `Clerk.BillingSubscriptionItem.NextPayment.Amount` (struct)
- `Clerk.BillingSubscriptionItem.NextPayment.Totals` (struct)
- `Clerk.BillingSubscriptionItem.NextPayment.Totals.Credits` (struct)
- `Clerk.BillingSubscriptionItem.NextPayment.Totals.Credits.Payer` (struct)
- `Clerk.BillingSubscriptionItem.NextPayment.Totals.Credits.Proration` (struct)
- `Clerk.BillingSubscriptionItem.NextPayment.Totals.Discounts` (struct)
- `Clerk.BillingSubscriptionItem.NextPayment.Totals.Discounts.Proration` (struct)
- `Clerk.BillingSubscriptionItem.Object` (enum)
- `Clerk.BillingSubscriptionItem.Payer` (struct)
- `Clerk.BillingSubscriptionItem.Payer.Object` (enum)
- `Clerk.BillingSubscriptionItem.PaymentSource` (struct)
- `Clerk.BillingSubscriptionItem.PaymentSource.Object` (enum)
- `Clerk.BillingSubscriptionItem.PaymentSource.PaymentMethod` (enum)
- `Clerk.BillingSubscriptionItem.PaymentSource.Status` (enum)
- `Clerk.BillingSubscriptionItem.Plan` (struct)
- `Clerk.BillingSubscriptionItem.Plan.AnnualFee` (struct)
- `Clerk.BillingSubscriptionItem.Plan.AnnualMonthlyFee` (struct)
- `Clerk.BillingSubscriptionItem.Plan.Fee` (struct)
- `Clerk.BillingSubscriptionItem.Plan.Object` (enum)
- `Clerk.BillingSubscriptionItem.PlanPeriod` (enum)
- `Clerk.BillingSubscriptionItem.Status` (enum)
- `Clerk.BiometricCredential` (struct)
- `Clerk.BiometricCredential.Algorithm` (enum)
- `Clerk.BiometricCredential.Object` (enum)
- `Clerk.BiometricCredential.Platform` (enum)
- `Clerk.BiometricCredential.Status` (enum)
- `Clerk.BlocklistIdentifier` (struct)
- `Clerk.BlocklistIdentifier.IdentifierType` (enum)
- `Clerk.BlocklistIdentifiers` (struct)
- `Clerk.CNameTarget` (struct)
- `Clerk.ClerkError` (struct)
- `Clerk.Client` (struct)
- `Clerk.Client.Object` (enum)
- `Clerk.CommerceCreditBalanceResponse` (struct)
- `Clerk.CommerceCreditBalanceResponse.Balance` (struct)
- `Clerk.CommerceCreditLedgerResponse` (struct)
- `Clerk.CommerceDiscountRedemptionResponse` (struct)
- `Clerk.CommerceDiscountRedemptionResponse.Amount` (struct)
- `Clerk.CommerceDiscountRedemptionResponse.AmountOff` (struct)
- `Clerk.CommerceDiscountRedemptionResponse.Effect` (enum)
- `Clerk.CommerceDiscountRedemptionResponse.Object` (enum)
- `Clerk.CommerceDiscountRedemptionResponse.Source` (enum)
- `Clerk.CommerceDiscountRedemptionResponse.Status` (enum)
- `Clerk.CommerceMoneyResponse` (struct)
- `Clerk.CommercePayerResponse` (struct)
- `Clerk.CommercePayerResponse.Object` (enum)
- `Clerk.CommercePaymentMethodResponse` (struct)
- `Clerk.CommercePaymentMethodResponse.Object` (enum)
- `Clerk.CommercePaymentMethodResponse.PaymentType` (enum)
- `Clerk.CommercePaymentMethodResponse.Status` (enum)
- `Clerk.CommercePerUnitTotal` (struct)
- `Clerk.CommercePerUnitTotalTier` (struct)
- `Clerk.CommercePlan` (struct)
- `Clerk.CommercePlan.AnnualFee` (struct)
- `Clerk.CommercePlan.AnnualMonthlyFee` (struct)
- `Clerk.CommercePlan.Fee` (struct)
- `Clerk.CommercePlan.Object` (enum)
- `Clerk.CommercePlanUnitPrice` (struct)
- `Clerk.CommercePlanUnitPriceTier` (struct)
- `Clerk.CommercePriceTransitionDetails` (struct)
- `Clerk.CommercePriceTransitionDetails.EffectiveMode` (enum)
- `Clerk.CommercePriceTransitionDetails.ImmediateCharge` (struct)
- `Clerk.CommercePriceTransitionDetails.PreviousSubscriptionItemStatus` (enum)
- `Clerk.CommercePriceTransitionResponse` (struct)
- `Clerk.CommercePriceTransitionResponse.Object` (enum)
- `Clerk.CommerceSubscription` (struct)
- `Clerk.CommerceSubscription.Object` (enum)
- `Clerk.CommerceSubscription.Status` (enum)
- `Clerk.CommerceSubscriptionCreditResponse` (struct)
- `Clerk.CommerceSubscriptionCreditResponse.Amount` (struct)
- `Clerk.CommerceSubscriptionItem` (struct)
- `Clerk.CommerceSubscriptionItem.Credits` (struct)
- `Clerk.CommerceSubscriptionItem.Credits.Payer` (struct)
- `Clerk.CommerceSubscriptionItem.Credits.Proration` (struct)
- `Clerk.CommerceSubscriptionItem.NextPayment` (struct)
- `Clerk.CommerceSubscriptionItem.NextPayment.Amount` (struct)
- `Clerk.CommerceSubscriptionItem.NextPayment.Totals` (struct)
- `Clerk.CommerceSubscriptionItem.NextPayment.Totals.Credits` (struct)
- `Clerk.CommerceSubscriptionItem.NextPayment.Totals.Credits.Payer` (struct)
- `Clerk.CommerceSubscriptionItem.NextPayment.Totals.Credits.Proration` (struct)
- `Clerk.CommerceSubscriptionItem.NextPayment.Totals.Discounts` (struct)
- `Clerk.CommerceSubscriptionItem.NextPayment.Totals.Discounts.Proration` (struct)
- `Clerk.CommerceSubscriptionItem.Object` (enum)
- `Clerk.CommerceSubscriptionItem.Plan` (struct)
- `Clerk.CommerceSubscriptionItem.Plan.AnnualFee` (struct)
- `Clerk.CommerceSubscriptionItem.Plan.AnnualMonthlyFee` (struct)
- `Clerk.CommerceSubscriptionItem.Plan.Fee` (struct)
- `Clerk.CommerceSubscriptionItem.Plan.Object` (enum)
- `Clerk.CommerceSubscriptionItem.PlanPeriod` (enum)
- `Clerk.CommerceSubscriptionItem.Seats` (struct)
- `Clerk.CommerceSubscriptionItem.Status` (enum)
- `Clerk.CommerceSubscriptionItem.Totals` (struct)
- `Clerk.CommerceSubscriptionItem.Totals.Credits` (struct)
- `Clerk.CommerceSubscriptionItem.Totals.Credits.Payer` (struct)
- `Clerk.CommerceSubscriptionItem.Totals.Credits.Proration` (struct)
- `Clerk.CommerceSubscriptionItem.Totals.Discounts` (struct)
- `Clerk.CommerceSubscriptionItem.Totals.Discounts.Proration` (struct)
- `Clerk.CommerceSubscriptionNextPayment` (struct)
- `Clerk.CommerceSubscriptionNextPayment.Totals` (struct)
- `Clerk.CommerceSubscriptionNextPayment.Totals.Credits` (struct)
- `Clerk.CommerceSubscriptionNextPayment.Totals.Credits.Payer` (struct)
- `Clerk.CommerceSubscriptionNextPayment.Totals.Credits.Proration` (struct)
- `Clerk.CommerceSubscriptionNextPayment.Totals.Discounts` (struct)
- `Clerk.CommerceSubscriptionNextPayment.Totals.Discounts.Proration` (struct)
- `Clerk.Cookies` (struct)
- `Clerk.Cookies.Object` (enum)
- `Clerk.DNSTarget` (struct)
- `Clerk.DNSTarget.AutomationDisposition` (enum)
- `Clerk.DNSTarget.RecordType` (enum)
- `Clerk.DeletedObject` (struct)
- `Clerk.Directory` (struct)
- `Clerk.Directory.CustomAttributes` (struct)
- `Clerk.Directory.Object` (enum)
- `Clerk.DirectoryGroup` (struct)
- `Clerk.DirectoryGroup.Object` (enum)
- `Clerk.DirectoryGroupMember` (struct)
- `Clerk.DirectoryGroupMember.Object` (enum)
- `Clerk.DirectoryGroupRoleMapping` (struct)
- `Clerk.DirectoryGroupRoleMapping.Object` (enum)
- `Clerk.Domain` (struct)
- `Clerk.Domain.Object` (enum)
- `Clerk.Domains` (struct)
- `Clerk.EmailAddress` (struct)
- `Clerk.EmailAddress.Object` (enum)
- `Clerk.EmailAddress.Verification` (enum)
- `Clerk.EnterpriseAccount` (struct)
- `Clerk.EnterpriseAccount.Object` (enum)
- `Clerk.EnterpriseAccount.ProtocolValue` (enum)
- `Clerk.EnterpriseAccount.Verification` (enum)
- `Clerk.EnterpriseAccountConnection` (struct)
- `Clerk.EnterpriseConnection` (struct)
- `Clerk.EnterpriseConnection.CustomAttributes` (struct)
- `Clerk.EnterpriseConnection.OauthConfig` (struct)
- `Clerk.EnterpriseConnection.Object` (enum)
- `Clerk.EnterpriseConnection.SamlConnection` (struct)
- `Clerk.EnterpriseConnection.SamlConnection.IdpCertificates` (struct)
- `Clerk.EnterpriseConnection.SamlConnection.LoginHint` (struct)
- `Clerk.EnterpriseConnection.SamlConnection.LoginHint.Mode` (enum)
- `Clerk.EnterpriseConnectionTestRun` (struct)
- `Clerk.EnterpriseConnectionTestRun.ConnectionType` (enum)
- `Clerk.EnterpriseConnectionTestRun.Logs` (struct)
- `Clerk.EnterpriseConnectionTestRun.Oauth` (struct)
- `Clerk.EnterpriseConnectionTestRun.ParsedUserInfo` (struct)
- `Clerk.EnterpriseConnectionTestRun.Saml` (struct)
- `Clerk.EnterpriseConnectionTestRun.Status` (enum)
- `Clerk.EnterpriseConnectionTestRunResponse` (struct)
- `Clerk.EnterpriseConnectionTestRuns` (struct)
- `Clerk.EnterpriseConnections` (struct)
- `Clerk.ExternalAccountWithVerification` (struct)
- `Clerk.ExternalAccountWithVerification.Object` (enum)
- `Clerk.ExternalAccountWithVerification.Verification` (enum)
- `Clerk.Failure` (enum)
- `Clerk.Failure.Explanation` (struct)
- `Clerk.Failure.Explanation.Entry` (struct)
- `Clerk.Failure.Refusal` (struct)
- `Clerk.Failure.Refusal.Body` (typealias)
- `Clerk.Failure.Refusal.Buffer` (typealias)
- `Clerk.Failure.Refusal.Failure` (typealias)
- `Clerk.Failure.Refusal.Input` (typealias)
- `Clerk.Failure.Refusal.Output` (typealias)
- `Clerk.FeatureResponse` (struct)
- `Clerk.FeatureResponse.Object` (enum)
- `Clerk.IdentificationLink` (struct)
- `Clerk.Instance` (struct)
- `Clerk.Instance.Object` (enum)
- `Clerk.InstanceCommunication` (struct)
- `Clerk.InstanceCommunication.Object` (enum)
- `Clerk.InstanceProtect` (struct)
- `Clerk.InstanceProtect.Object` (enum)
- `Clerk.InstanceRestrictions` (struct)
- `Clerk.InstanceRestrictions.Object` (enum)
- `Clerk.Invitation` (struct)
- `Clerk.Invitation.Object` (enum)
- `Clerk.Invitation.Status` (enum)
- `Clerk.JWKS` (struct)
- `Clerk.JWKS.Keys` (enum)
- `Clerk.JWKSEcdsaPrivateKey` (struct)
- `Clerk.JWKSEcdsaPrivateKey.Kty` (enum)
- `Clerk.JWKSEcdsaPublicKey` (struct)
- `Clerk.JWKSEcdsaPublicKey.Kty` (enum)
- `Clerk.JWKSEd25519PrivateKey` (struct)
- `Clerk.JWKSEd25519PrivateKey.Crv` (enum)
- `Clerk.JWKSEd25519PrivateKey.Kty` (enum)
- `Clerk.JWKSEd25519PublicKey` (struct)
- `Clerk.JWKSEd25519PublicKey.Crv` (enum)
- `Clerk.JWKSEd25519PublicKey.Kty` (enum)
- `Clerk.JWKSRsaPrivateKey` (struct)
- `Clerk.JWKSRsaPrivateKey.Kty` (enum)
- `Clerk.JWKSRsaPublicKey` (struct)
- `Clerk.JWKSRsaPublicKey.Kty` (enum)
- `Clerk.JWKSSymmetricKey` (struct)
- `Clerk.JWKSSymmetricKey.Kty` (enum)
- `Clerk.JWTTemplate` (struct)
- `Clerk.JWTTemplate.Object` (enum)
- `Clerk.Joined` (struct)
- `Clerk.Joined.Fields` (struct)
- `Clerk.Joined.Fields.Buffer` (typealias)
- `Clerk.Joined.Fields.Failure` (typealias)
- `Clerk.Joined.Fields.Input` (typealias)
- `Clerk.Joined.Fields.Output` (typealias)
- `Clerk.Log` (struct)
- `Clerk.Log.Impersonator` (struct)
- `Clerk.LogApplicationContext` (struct)
- `Clerk.LogBrowserContext` (struct)
- `Clerk.LogContext` (struct)
- `Clerk.LogDeviceContext` (struct)
- `Clerk.LogDomainContext` (struct)
- `Clerk.LogEnvironmentContext` (struct)
- `Clerk.LogGroup` (struct)
- `Clerk.LogGroup.FirstEvent` (struct)
- `Clerk.LogGroup.FirstEvent.Impersonator` (struct)
- `Clerk.LogGroup.Object` (enum)
- `Clerk.LogLocationContext` (struct)
- `Clerk.LogSchema` (struct)
- `Clerk.LogSchemaField` (struct)
- `Clerk.LogSchemaField.TypeValue` (enum)
- `Clerk.LogSchemaList` (struct)
- `Clerk.LogWithPayload` (struct)
- `Clerk.LogWithPayload.Impersonator` (struct)
- `Clerk.Machine` (struct)
- `Clerk.Machine.Object` (enum)
- `Clerk.MachineScope` (struct)
- `Clerk.MachineScope.Object` (enum)
- `Clerk.MachineWithoutScopedMachines` (struct)
- `Clerk.MachineWithoutScopedMachines.Object` (enum)
- `Clerk.OAuthApplication` (struct)
- `Clerk.OAuthApplication.ClientIdMetadataDocumentDetails` (struct)
- `Clerk.OAuthApplication.ClientIdMetadataDocumentDetails.MetadataStatus` (enum)
- `Clerk.OAuthApplication.ClientIdMetadataDocumentDetails.Status` (enum)
- `Clerk.OAuthApplication.Object` (enum)
- `Clerk.OAuthApplicationSettings` (struct)
- `Clerk.OAuthApplicationSettings.Object` (enum)
- `Clerk.OAuthApplicationWithSecret` (struct)
- `Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails` (struct)
- `Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails.MetadataStatus` (enum)
- `Clerk.OAuthApplicationWithSecret.ClientIdMetadataDocumentDetails.Status` (enum)
- `Clerk.OAuthApplicationWithSecret.Object` (enum)
- `Clerk.OAuthApplications` (struct)
- `Clerk.Organization` (struct)
- `Clerk.Organization.Object` (enum)
- `Clerk.OrganizationCursorPage` (struct)
- `Clerk.OrganizationCursorPage.Cursor` (struct)
- `Clerk.OrganizationDomain` (struct)
- `Clerk.OrganizationDomain.AffiliationVerification` (struct)
- `Clerk.OrganizationDomain.EnrollmentMode` (enum)
- `Clerk.OrganizationDomain.Object` (enum)
- `Clerk.OrganizationDomain.OwnershipVerification` (struct)
- `Clerk.OrganizationDomain.PublicOrganizationData` (struct)
- `Clerk.OrganizationDomain.Verification` (struct)
- `Clerk.OrganizationDomains` (struct)
- `Clerk.OrganizationInvitation` (struct)
- `Clerk.OrganizationInvitation.Object` (enum)
- `Clerk.OrganizationInvitationPublicOrganizationData` (struct)
- `Clerk.OrganizationInvitationPublicUserData` (struct)
- `Clerk.OrganizationInvitationWithPublicOrganizationData` (struct)
- `Clerk.OrganizationInvitationWithPublicOrganizationData.Object` (enum)
- `Clerk.OrganizationInvitations` (struct)
- `Clerk.OrganizationInvitationsWithPublicOrganizationData` (struct)
- `Clerk.OrganizationMembership` (struct)
- `Clerk.OrganizationMembership.Object` (enum)
- `Clerk.OrganizationMembership.Organization` (struct)
- `Clerk.OrganizationMembership.Organization.Object` (enum)
- `Clerk.OrganizationMembershipPublicUserData` (struct)
- `Clerk.OrganizationMemberships` (struct)
- `Clerk.OrganizationSettings` (struct)
- `Clerk.OrganizationSettings.DomainsEnrollmentModes` (enum)
- `Clerk.OrganizationSettings.Object` (enum)
- `Clerk.OrganizationWithLogo` (struct)
- `Clerk.OrganizationWithLogo.Object` (enum)
- `Clerk.Organizations` (struct)
- `Clerk.OrganizationsWithoutTotalCount` (struct)
- `Clerk.PaginatedBillingPaymentAttemptResponse` (struct)
- `Clerk.PaginatedBillingPriceResponse` (struct)
- `Clerk.PaginatedBillingStatementResponse` (struct)
- `Clerk.PaginatedCommercePlanResponse` (struct)
- `Clerk.PaginatedCommerceSubscriptionItemResponse` (struct)
- `Clerk.Passkey` (struct)
- `Clerk.Passkey.Object` (enum)
- `Clerk.Permission` (struct)
- `Clerk.Permission.Object` (enum)
- `Clerk.Permissions` (struct)
- `Clerk.PhoneNumber` (struct)
- `Clerk.PhoneNumber.Object` (enum)
- `Clerk.PhoneNumber.Verification` (enum)
- `Clerk.ProxyCheck` (struct)
- `Clerk.ProxyCheck.Object` (enum)
- `Clerk.RedirectURL` (struct)
- `Clerk.RedirectURL.Object` (enum)
- `Clerk.Reverification` (struct)
- `Clerk.Reverification.Level` (enum)
- `Clerk.Reverification.Object` (enum)
- `Clerk.Reverification.Status` (enum)
- `Clerk.RevokedClient` (struct)
- `Clerk.RevokedClient.Object` (enum)
- `Clerk.RevokedClientSession` (struct)
- `Clerk.RevokedClientSession.Object` (enum)
- `Clerk.RevokedClientSession.Status` (enum)
- `Clerk.Role` (struct)
- `Clerk.Role.Object` (enum)
- `Clerk.RoleSet` (struct)
- `Clerk.RoleSet.CreatorRole` (struct)
- `Clerk.RoleSet.CreatorRole.Object` (enum)
- `Clerk.RoleSet.DefaultRole` (struct)
- `Clerk.RoleSet.DefaultRole.Object` (enum)
- `Clerk.RoleSet.Object` (enum)
- `Clerk.RoleSet.RoleSetMigration` (struct)
- `Clerk.RoleSet.RoleSetMigration.Object` (enum)
- `Clerk.RoleSet.TypeValue` (enum)
- `Clerk.RoleSetItem` (struct)
- `Clerk.RoleSetItem.Object` (enum)
- `Clerk.RoleSets` (struct)
- `Clerk.Roles` (struct)
- `Clerk.SAMLAccount` (struct)
- `Clerk.SAMLAccount.Object` (enum)
- `Clerk.SAMLAccount.Verification` (enum)
- `Clerk.SAMLAccountConnection` (struct)
- `Clerk.SAMLConnection` (struct)
- `Clerk.SAMLConnection.IdpCertificates` (struct)
- `Clerk.SAMLConnection.Object` (enum)
- `Clerk.SAMLConnectionAttributeMapping` (struct)
- `Clerk.SAMLConnectionLoginHint` (struct)
- `Clerk.SAMLConnectionLoginHint.Mode` (enum)
- `Clerk.SAMLConnections` (struct)
- `Clerk.SCIMDirectory` (struct)
- `Clerk.SCIMDirectory.CustomAttributes` (struct)
- `Clerk.SCIMDirectory.Object` (enum)
- `Clerk.SCIMGroupRoleMapping` (struct)
- `Clerk.SCIMGroupRoleMapping.Object` (enum)
- `Clerk.SCIMUserMetadata` (struct)
- `Clerk.SCIMUserMetadata.Groups` (struct)
- `Clerk.SSOBypassAllowlistPublicUserData` (struct)
- `Clerk.SSOBypassAllowlistUser` (struct)
- `Clerk.SSOBypassAllowlistUser.Object` (enum)
- `Clerk.Session` (struct)
- `Clerk.Session.Object` (enum)
- `Clerk.Session.Status` (enum)
- `Clerk.SessionActivityResponse` (struct)
- `Clerk.SessionRefresh` (enum)
- `Clerk.SessionTask` (struct)
- `Clerk.SignInToken` (struct)
- `Clerk.SignInToken.Object` (enum)
- `Clerk.SignInToken.Status` (enum)
- `Clerk.SignUp` (struct)
- `Clerk.SignUp.Object` (enum)
- `Clerk.SignUp.Status` (enum)
- `Clerk.SignUpVerification` (struct)
- `Clerk.SignUpVerification.NextAction` (enum)
- `Clerk.SignUpVerifications` (struct)
- `Clerk.SigningKey` (struct)
- `Clerk.SigningKey.Algorithm` (enum)
- `Clerk.SigningKey.Object` (enum)
- `Clerk.SigningKey.Status` (enum)
- `Clerk.SigningKeys` (struct)
- `Clerk.SubscriptionPerUnitTotal` (struct)
- `Clerk.SubscriptionPerUnitTotalTier` (struct)
- `Clerk.SvixURL` (struct)
- `Clerk.Template` (struct)
- `Clerk.TestingToken` (struct)
- `Clerk.TestingToken.Object` (enum)
- `Clerk.Token` (struct)
- `Clerk.Token.Object` (enum)
- `Clerk.TotalCount` (struct)
- `Clerk.TotalCount.Object` (enum)
- `Clerk.TrustedDevice` (struct)
- `Clerk.TrustedDevice.Algorithm` (enum)
- `Clerk.TrustedDevice.Object` (enum)
- `Clerk.TrustedDevice.Platform` (enum)
- `Clerk.TrustedDevice.Status` (enum)
- `Clerk.User` (struct)
- `Clerk.User.Directory` (struct)
- `Clerk.User.Directory.Groups` (struct)
- `Clerk.User.Object` (enum)
- `Clerk.User.Scim` (struct)
- `Clerk.User.Scim.Groups` (struct)
- `Clerk.UserCursorPage` (struct)
- `Clerk.UserCursorPage.Cursor` (struct)
- `Clerk.VerificationAdmin` (struct)
- `Clerk.VerificationAdmin.Status` (enum)
- `Clerk.VerificationAdmin.Strategy` (enum)
- `Clerk.VerificationEmailLink` (struct)
- `Clerk.VerificationEmailLink.Status` (enum)
- `Clerk.VerificationEmailLink.Strategy` (enum)
- `Clerk.VerificationFromOauth` (struct)
- `Clerk.VerificationFromOauth.Status` (enum)
- `Clerk.VerificationGoogleOneTap` (struct)
- `Clerk.VerificationGoogleOneTap.Status` (enum)
- `Clerk.VerificationGoogleOneTap.Strategy` (enum)
- `Clerk.VerificationOauth` (struct)
- `Clerk.VerificationOauth.Status` (enum)
- `Clerk.VerificationOtp` (struct)
- `Clerk.VerificationOtp.Status` (enum)
- `Clerk.VerificationOtp.Strategy` (enum)
- `Clerk.VerificationPasskey` (struct)
- `Clerk.VerificationPasskey.Status` (enum)
- `Clerk.VerificationPasskey.Strategy` (enum)
- `Clerk.VerificationSaml` (struct)
- `Clerk.VerificationSaml.Status` (enum)
- `Clerk.VerificationSaml.Strategy` (enum)
- `Clerk.VerificationScim` (struct)
- `Clerk.VerificationScim.Status` (enum)
- `Clerk.VerificationScim.Strategy` (enum)
- `Clerk.VerificationTicket` (struct)
- `Clerk.VerificationTicket.Status` (enum)
- `Clerk.VerificationTicket.Strategy` (enum)
- `Clerk.VerificationWeb3` (struct)
- `Clerk.VerificationWeb3.Status` (enum)
- `Clerk.VerificationWeb3.Strategy` (enum)
- `Clerk.WaitlistEntry` (struct)
- `Clerk.WaitlistEntry.Invitation` (struct)
- `Clerk.WaitlistEntry.Invitation.Object` (enum)
- `Clerk.WaitlistEntry.Invitation.Status` (enum)
- `Clerk.WaitlistEntry.Object` (enum)
- `Clerk.WaitlistEntry.Status` (enum)
- `Clerk.Web3Wallet` (struct)
- `Clerk.Web3Wallet.Object` (enum)
- `Clerk.Web3Wallet.Verification` (enum)

## Operations

### `ClerkContracts1.ActorTokens`

- `create(_:)`: `POST /v1/actor_tokens`
- `revoke(actorTokenId:)`: `POST /v1/actor_tokens/{actorTokenId}/revoke`

### `ClerkContracts1.AllowlistIdentifiers`

- `list(_:)`: `GET /v1/allowlist_identifiers`
- `create(_:)`: `POST /v1/allowlist_identifiers`
- `delete(identifierId:)`: `DELETE /v1/allowlist_identifiers/{identifierId}`

### `ClerkContracts1.BetaFeatures.Domain`

- `update(_:)`: `PUT /v1/beta_features/domain`

### `ClerkContracts1.BetaFeatures.InstanceSettings`

- `update(_:)`: `PATCH /v1/beta_features/instance_settings`

### `ClerkContracts1.BlocklistIdentifiers`

- `list()`: `GET /v1/blocklist_identifiers`
- `create(_:)`: `POST /v1/blocklist_identifiers`
- `delete(identifierId:)`: `DELETE /v1/blocklist_identifiers/{identifierId}`

### `ClerkContracts1.Clients`

- `list(_:)`: `GET /v1/clients`
- `get(clientId:)`: `GET /v1/clients/{clientId}`
- `revoke(clientId:)`: `POST /v1/clients/{clientId}/revoke`

### `ClerkContracts1.Clients.Verify`

- `create(_:)`: `POST /v1/clients/verify`

### `ClerkContracts1.Domains`

- `list()`: `GET /v1/domains`
- `create(_:)`: `POST /v1/domains`
- `update(domainId:_:)`: `PATCH /v1/domains/{domainId}`
- `delete(domainId:)`: `DELETE /v1/domains/{domainId}`

### `ClerkContracts1.EmailAddresses`

- `create(_:)`: `POST /v1/email_addresses`
- `get(emailAddressId:)`: `GET /v1/email_addresses/{emailAddressId}`
- `update(emailAddressId:_:)`: `PATCH /v1/email_addresses/{emailAddressId}`
- `delete(emailAddressId:)`: `DELETE /v1/email_addresses/{emailAddressId}`
- `prepareVerification(emailAddressId:)`: `POST /v1/email_addresses/{emailAddressId}/prepare_verification`
- `attemptVerification(emailAddressId:_:)`: `POST /v1/email_addresses/{emailAddressId}/attempt_verification`

### `ClerkContracts1.Instance`

- `get()`: `GET /v1/instance`
- `update(_:)`: `PATCH /v1/instance`

### `ClerkContracts1.Instance.ChangeDomain`

- `create(_:)`: `POST /v1/instance/change_domain`

### `ClerkContracts1.Instance.Communication`

- `get()`: `GET /v1/instance/communication`
- `update(_:)`: `PATCH /v1/instance/communication`

### `ClerkContracts1.Instance.OauthApplicationSettings`

- `get()`: `GET /v1/instance/oauth_application_settings`
- `update(_:)`: `PATCH /v1/instance/oauth_application_settings`

### `ClerkContracts1.Instance.OrganizationSettings`

- `get()`: `GET /v1/instance/organization_settings`
- `update(_:)`: `PATCH /v1/instance/organization_settings`

### `ClerkContracts1.Instance.Protect`

- `get()`: `GET /v1/instance/protect`
- `update(_:)`: `PATCH /v1/instance/protect`

### `ClerkContracts1.Instance.Restrictions`

- `update(_:)`: `PATCH /v1/instance/restrictions`

### `ClerkContracts1.Invitations`

- `list(_:)`: `GET /v1/invitations`
- `create(_:)`: `POST /v1/invitations`
- `delete(invitationId:)`: `DELETE /v1/invitations/{invitationId}`
- `revoke(invitationId:)`: `POST /v1/invitations/{invitationId}/revoke`

### `ClerkContracts1.Invitations.Bulk`

- `create(_:)`: `POST /v1/invitations/bulk`

### `ClerkContracts1.Jwks`

- `get()`: `GET /v1/jwks`

### `ClerkContracts1.JwtTemplates`

- `list(_:)`: `GET /v1/jwt_templates`
- `create(_:)`: `POST /v1/jwt_templates`
- `get(templateId:)`: `GET /v1/jwt_templates/{templateId}`
- `update(templateId:_:)`: `PATCH /v1/jwt_templates/{templateId}`
- `delete(templateId:)`: `DELETE /v1/jwt_templates/{templateId}`

### `ClerkContracts1.Machines`

- `list(_:)`: `GET /v1/machines`
- `create(_:)`: `POST /v1/machines`
- `get(machineId:)`: `GET /v1/machines/{machineId}`
- `update(machineId:_:)`: `PATCH /v1/machines/{machineId}`
- `delete(machineId:)`: `DELETE /v1/machines/{machineId}`

### `ClerkContracts1.Machines.Scopes`

- `create(machineId:_:)`: `POST /v1/machines/{machineId}/scopes`
- `delete(machineId:otherMachineId:)`: `DELETE /v1/machines/{machineId}/scopes/{otherMachineId}`

### `ClerkContracts1.Machines.SecretKey`

- `get(machineId:)`: `GET /v1/machines/{machineId}/secret_key`

### `ClerkContracts1.Machines.SecretKey.Rotate`

- `create(machineId:_:)`: `POST /v1/machines/{machineId}/secret_key/rotate`

### `ClerkContracts1.OrganizationInvitations`

- `list(_:)`: `GET /v1/organization_invitations`

### `ClerkContracts1.Organizations`

- `list(_:)`: `GET /v1/organizations`
- `create(_:)`: `POST /v1/organizations`
- `get(organizationId:_:)`: `GET /v1/organizations/{organizationId}`
- `update(organizationId:_:)`: `PATCH /v1/organizations/{organizationId}`
- `delete(organizationId:)`: `DELETE /v1/organizations/{organizationId}`

### `ClerkContracts1.Organizations.Billing.Credits`

- `get(organizationId:)`: `GET /v1/organizations/{organizationId}/billing/credits`
- `create(organizationId:_:)`: `POST /v1/organizations/{organizationId}/billing/credits`

### `ClerkContracts1.Organizations.Billing.Subscription`

- `get(organizationId:)`: `GET /v1/organizations/{organizationId}/billing/subscription`

### `ClerkContracts1.Organizations.Domains`

- `list(organizationId:_:)`: `GET /v1/organizations/{organizationId}/domains`
- `create(organizationId:_:)`: `POST /v1/organizations/{organizationId}/domains`
- `update(organizationId:domainId:_:)`: `PATCH /v1/organizations/{organizationId}/domains/{domainId}`
- `delete(organizationId:domainId:)`: `DELETE /v1/organizations/{organizationId}/domains/{domainId}`
- `verifyOwnership(organizationId:domainId:)`: `POST /v1/organizations/{organizationId}/domains/{domainId}/verify_ownership`

### `ClerkContracts1.Organizations.Invitations`

- `list(organizationId:_:)`: `GET /v1/organizations/{organizationId}/invitations`
- `create(organizationId:_:)`: `POST /v1/organizations/{organizationId}/invitations`
- `get(organizationId:invitationId:)`: `GET /v1/organizations/{organizationId}/invitations/{invitationId}`
- `revoke(organizationId:invitationId:_:)`: `POST /v1/organizations/{organizationId}/invitations/{invitationId}/revoke`

### `ClerkContracts1.Organizations.Invitations.Bulk`

- `create(organizationId:_:)`: `POST /v1/organizations/{organizationId}/invitations/bulk`

### `ClerkContracts1.Organizations.Invitations.Pending`

- `list(organizationId:_:)`: `GET /v1/organizations/{organizationId}/invitations/pending`

### `ClerkContracts1.Organizations.Logo`

- `replace(organizationId:_:)`: `PUT /v1/organizations/{organizationId}/logo`
- `delete(organizationId:)`: `DELETE /v1/organizations/{organizationId}/logo`

### `ClerkContracts1.Organizations.Memberships`

- `list(organizationId:_:)`: `GET /v1/organizations/{organizationId}/memberships`
- `create(organizationId:_:)`: `POST /v1/organizations/{organizationId}/memberships`
- `update(organizationId:userId:_:)`: `PATCH /v1/organizations/{organizationId}/memberships/{userId}`
- `delete(organizationId:userId:)`: `DELETE /v1/organizations/{organizationId}/memberships/{userId}`

### `ClerkContracts1.Organizations.Memberships.Metadata`

- `update(organizationId:userId:_:)`: `PATCH /v1/organizations/{organizationId}/memberships/{userId}/metadata`

### `ClerkContracts1.Organizations.Metadata`

- `replace(organizationId:_:)`: `PUT /v1/organizations/{organizationId}/metadata`
- `update(organizationId:_:)`: `PATCH /v1/organizations/{organizationId}/metadata`

### `ClerkContracts1.PhoneNumbers`

- `create(_:)`: `POST /v1/phone_numbers`
- `get(phoneNumberId:)`: `GET /v1/phone_numbers/{phoneNumberId}`
- `update(phoneNumberId:_:)`: `PATCH /v1/phone_numbers/{phoneNumberId}`
- `delete(phoneNumberId:)`: `DELETE /v1/phone_numbers/{phoneNumberId}`
- `prepareVerification(phoneNumberId:)`: `POST /v1/phone_numbers/{phoneNumberId}/prepare_verification`
- `attemptVerification(phoneNumberId:_:)`: `POST /v1/phone_numbers/{phoneNumberId}/attempt_verification`

### `ClerkContracts1.Public.Interstitial`

- `get(_:)`: `GET /v1/public/interstitial`

### `ClerkContracts1.Sessions`

- `list(_:)`: `GET /v1/sessions`
- `create(_:)`: `POST /v1/sessions`
- `get(sessionId:)`: `GET /v1/sessions/{sessionId}`
- `update(sessionId:_:)`: `PATCH /v1/sessions/{sessionId}`
- `refresh(sessionId:_:)`: `POST /v1/sessions/{sessionId}/refresh`
- `revoke(sessionId:_:)`: `POST /v1/sessions/{sessionId}/revoke`

### `ClerkContracts1.Sessions.Reverifications`

- `get(sessionId:reverificationId:)`: `GET /v1/sessions/{sessionId}/reverifications/{reverificationId}`

### `ClerkContracts1.Sessions.Tokens`

- `create(sessionId:_:)`: `POST /v1/sessions/{sessionId}/tokens`
- `create(sessionId:templateName:_:)`: `POST /v1/sessions/{sessionId}/tokens/{templateName}`

### `ClerkContracts1.Templates`

- `list(templateType:_:)`: `GET /v1/templates/{templateType}`
- `get(templateType:slug:)`: `GET /v1/templates/{templateType}/{slug}`
- `upsert(templateType:slug:_:)`: `PUT /v1/templates/{templateType}/{slug}`
- `revert(templateType:slug:)`: `POST /v1/templates/{templateType}/{slug}/revert`
- `preview(templateType:slug:_:)`: `POST /v1/templates/{templateType}/{slug}/preview`
- `toggleDelivery(templateType:slug:_:)`: `POST /v1/templates/{templateType}/{slug}/toggle_delivery`

### `ClerkContracts1.Users`

- `list(_:)`: `GET /v1/users`
- `create(_:)`: `POST /v1/users`
- `get(userId:_:)`: `GET /v1/users/{userId}`
- `update(userId:_:)`: `PATCH /v1/users/{userId}`
- `delete(userId:)`: `DELETE /v1/users/{userId}`
- `banUserId(userId:)`: `POST /v1/users/{userId}/ban`
- `unbanUserId(userId:)`: `POST /v1/users/{userId}/unban`
- `lock(userId:)`: `POST /v1/users/{userId}/lock`
- `unlock(userId:)`: `POST /v1/users/{userId}/unlock`
- `merge(userId:_:)`: `POST /v1/users/{userId}/merge`
- `removePassword(userId:_:)`: `POST /v1/users/{userId}/remove_password`
- `verifyPassword(userId:_:)`: `POST /v1/users/{userId}/verify_password`
- `verifyTotp(userId:_:)`: `POST /v1/users/{userId}/verify_totp`

### `ClerkContracts1.Users.BackupCode`

- `delete(userId:)`: `DELETE /v1/users/{userId}/backup_code`

### `ClerkContracts1.Users.Ban`

- `create(_:)`: `POST /v1/users/ban`

### `ClerkContracts1.Users.Billing.Credits`

- `get(userId:)`: `GET /v1/users/{userId}/billing/credits`
- `create(userId:_:)`: `POST /v1/users/{userId}/billing/credits`

### `ClerkContracts1.Users.Billing.Subscription`

- `get(userId:)`: `GET /v1/users/{userId}/billing/subscription`

### `ClerkContracts1.Users.BiometricCredentials`

- `list(userId:)`: `GET /v1/users/{userId}/biometric_credentials`
- `delete(userId:biometricCredentialId:)`: `DELETE /v1/users/{userId}/biometric_credentials/{biometricCredentialId}`

### `ClerkContracts1.Users.Count`

- `get(_:)`: `GET /v1/users/count`

### `ClerkContracts1.Users.EmailAddress`

- `replace(userId:_:)`: `PUT /v1/users/{userId}/email_address`

### `ClerkContracts1.Users.ExternalAccounts`

- `delete(userId:externalAccountId:)`: `DELETE /v1/users/{userId}/external_accounts/{externalAccountId}`

### `ClerkContracts1.Users.Metadata`

- `replace(userId:_:)`: `PUT /v1/users/{userId}/metadata`
- `update(userId:_:)`: `PATCH /v1/users/{userId}/metadata`

### `ClerkContracts1.Users.Mfa`

- `delete(userId:)`: `DELETE /v1/users/{userId}/mfa`

### `ClerkContracts1.Users.OauthAccessTokens`

- `list(userId:provider:_:)`: `GET /v1/users/{userId}/oauth_access_tokens/{provider}`

### `ClerkContracts1.Users.OrganizationInvitations`

- `list(userId:_:)`: `GET /v1/users/{userId}/organization_invitations`

### `ClerkContracts1.Users.OrganizationMemberships`

- `list(userId:_:)`: `GET /v1/users/{userId}/organization_memberships`

### `ClerkContracts1.Users.Passkeys`

- `delete(userId:passkeyIdentificationId:)`: `DELETE /v1/users/{userId}/passkeys/{passkeyIdentificationId}`

### `ClerkContracts1.Users.Password.SetCompromised`

- `create(userId:_:)`: `POST /v1/users/{userId}/password/set_compromised`

### `ClerkContracts1.Users.Password.UnsetCompromised`

- `create(userId:)`: `POST /v1/users/{userId}/password/unset_compromised`

### `ClerkContracts1.Users.PhoneNumber`

- `replace(userId:_:)`: `PUT /v1/users/{userId}/phone_number`

### `ClerkContracts1.Users.ProfileImage`

- `create(userId:_:)`: `POST /v1/users/{userId}/profile_image`
- `delete(userId:)`: `DELETE /v1/users/{userId}/profile_image`

### `ClerkContracts1.Users.Totp`

- `delete(userId:)`: `DELETE /v1/users/{userId}/totp`

### `ClerkContracts1.Users.TrustedDevices`

- `list(userId:)`: `GET /v1/users/{userId}/trusted_devices`
- `delete(userId:trustedDeviceId:)`: `DELETE /v1/users/{userId}/trusted_devices/{trustedDeviceId}`

### `ClerkContracts1.Users.Unban`

- `create(_:)`: `POST /v1/users/unban`

### `ClerkContracts1.Users.Web3Wallets`

- `delete(userId:web3WalletIdentificationId:)`: `DELETE /v1/users/{userId}/web3_wallets/{web3WalletIdentificationId}`

### `ClerkContracts1.Webhooks.Svix`

- `create()`: `POST /v1/webhooks/svix`
- `delete()`: `DELETE /v1/webhooks/svix`

### `ClerkContracts1.Webhooks.SvixUrl`

- `create()`: `POST /v1/webhooks/svix_url`

### `ClerkContracts2.AdminPortalLinkTokens`

- `create(_:)`: `POST /v1/admin_portal_link_tokens`
- `revoke(adminPortalLinkTokenId:_:)`: `POST /v1/admin_portal_link_tokens/{adminPortalLinkTokenId}/revoke`

### `ClerkContracts2.Agents.Tasks`

- `create(_:)`: `POST /v1/agents/tasks`
- `revoke(agentTaskId:)`: `POST /v1/agents/tasks/{agentTaskId}/revoke`

### `ClerkContracts2.ApiKeys`

- `list(_:)`: `GET /v1/api_keys`
- `create(_:)`: `POST /v1/api_keys`
- `get(apiKeyId:)`: `GET /v1/api_keys/{apiKeyId}`
- `update(apiKeyId:_:)`: `PATCH /v1/api_keys/{apiKeyId}`
- `delete(apiKeyId:)`: `DELETE /v1/api_keys/{apiKeyId}`
- `revoke(apiKeyId:_:)`: `POST /v1/api_keys/{apiKeyId}/revoke`

### `ClerkContracts2.ApiKeys.Secret`

- `get(apiKeyId:)`: `GET /v1/api_keys/{apiKeyId}/secret`

### `ClerkContracts2.ApiKeys.Verify`

- `create(_:)`: `POST /v1/api_keys/verify`

### `ClerkContracts2.Billing.Plans`

- `list(_:)`: `GET /v1/billing/plans`

### `ClerkContracts2.Billing.Prices`

- `list(_:)`: `GET /v1/billing/prices`
- `create(_:)`: `POST /v1/billing/prices`

### `ClerkContracts2.Billing.Statements`

- `list(_:)`: `GET /v1/billing/statements`
- `get(statementId:)`: `GET /v1/billing/statements/{statementId}`

### `ClerkContracts2.Billing.Statements.PaymentAttempts`

- `list(statementId:_:)`: `GET /v1/billing/statements/{statementId}/payment_attempts`

### `ClerkContracts2.Billing.SubscriptionItems`

- `list(_:)`: `GET /v1/billing/subscription_items`
- `cancel(subscriptionItemId:_:)`: `DELETE /v1/billing/subscription_items/{subscriptionItemId}`
- `extendFreeTrial(subscriptionItemId:_:)`: `POST /v1/billing/subscription_items/{subscriptionItemId}/extend_free_trial`
- `priceTransition(subscriptionItemId:_:)`: `POST /v1/billing/subscription_items/{subscriptionItemId}/price_transition`

### `ClerkContracts2.Billing.SubscriptionItems.Discounts`

- `create(subscriptionItemId:_:)`: `POST /v1/billing/subscription_items/{subscriptionItemId}/discounts`
- `delete(subscriptionItemId:discountId:)`: `DELETE /v1/billing/subscription_items/{subscriptionItemId}/discounts/{discountId}`

### `ClerkContracts2.Directories`

- `list(_:)`: `GET /v1/directories`
- `create(_:)`: `POST /v1/directories`
- `get(directoryId:)`: `GET /v1/directories/{directoryId}`
- `update(directoryId:_:)`: `PATCH /v1/directories/{directoryId}`
- `delete(directoryId:)`: `DELETE /v1/directories/{directoryId}`
- `rotateApiKey(directoryId:)`: `POST /v1/directories/{directoryId}/rotate_api_key`

### `ClerkContracts2.Directories.GroupRoleMappings`

- `list(directoryId:)`: `GET /v1/directories/{directoryId}/group_role_mappings`
- `create(directoryId:_:)`: `POST /v1/directories/{directoryId}/group_role_mappings`
- `replace(directoryId:_:)`: `PUT /v1/directories/{directoryId}/group_role_mappings`
- `delete(directoryId:mappingId:)`: `DELETE /v1/directories/{directoryId}/group_role_mappings/{mappingId}`

### `ClerkContracts2.Directories.Groups`

- `list(directoryId:_:)`: `GET /v1/directories/{directoryId}/groups`
- `get(directoryId:groupId:)`: `GET /v1/directories/{directoryId}/groups/{groupId}`

### `ClerkContracts2.Directories.Groups.Members`

- `list(directoryId:groupId:_:)`: `GET /v1/directories/{directoryId}/groups/{groupId}/members`

### `ClerkContracts2.EnterpriseConnections`

- `list(_:)`: `GET /v1/enterprise_connections`
- `create(_:)`: `POST /v1/enterprise_connections`
- `get(enterpriseConnectionId:)`: `GET /v1/enterprise_connections/{enterpriseConnectionId}`
- `update(enterpriseConnectionId:_:)`: `PATCH /v1/enterprise_connections/{enterpriseConnectionId}`
- `delete(enterpriseConnectionId:)`: `DELETE /v1/enterprise_connections/{enterpriseConnectionId}`

### `ClerkContracts2.EnterpriseConnections.TestRuns`

- `list(enterpriseConnectionId:_:)`: `GET /v1/enterprise_connections/{enterpriseConnectionId}/test_runs`
- `create(enterpriseConnectionId:)`: `POST /v1/enterprise_connections/{enterpriseConnectionId}/test_runs`

### `ClerkContracts2.Logs`

- `list(_:)`: `GET /v1/logs`
- `get(eventTimeAndId:)`: `GET /v1/logs/{eventTimeAndId}`

### `ClerkContracts2.Logs.Groups.Events`

- `list(groupId:_:)`: `GET /v1/logs/groups/{groupId}/events`

### `ClerkContracts2.Logs.Schemas`

- `get(_:)`: `GET /v1/logs/schemas`

### `ClerkContracts2.Logs.Types`

- `list()`: `GET /v1/logs/types`

### `ClerkContracts2.M2mTokens`

- `list(_:)`: `GET /v1/m2m_tokens`
- `create(_:)`: `POST /v1/m2m_tokens`
- `revoke(m2mTokenId:_:)`: `POST /v1/m2m_tokens/{m2mTokenId}/revoke`

### `ClerkContracts2.M2mTokens.Verify`

- `create(_:)`: `POST /v1/m2m_tokens/verify`

### `ClerkContracts2.OauthApplications`

- `list(_:)`: `GET /v1/oauth_applications`
- `create(_:)`: `POST /v1/oauth_applications`
- `get(oauthApplicationId:)`: `GET /v1/oauth_applications/{oauthApplicationId}`
- `update(oauthApplicationId:_:)`: `PATCH /v1/oauth_applications/{oauthApplicationId}`
- `delete(oauthApplicationId:)`: `DELETE /v1/oauth_applications/{oauthApplicationId}`
- `rotateSecret(oauthApplicationId:)`: `POST /v1/oauth_applications/{oauthApplicationId}/rotate_secret`
- `revokeToken(oauthApplicationId:_:)`: `POST /v1/oauth_applications/{oauthApplicationId}/revoke_token`

### `ClerkContracts2.OauthApplications.AccessTokens.Verify`

- `create(_:)`: `POST /v1/oauth_applications/access_tokens/verify`

### `ClerkContracts2.OauthApplications.Logo`

- `replace(oauthApplicationId:_:)`: `PUT /v1/oauth_applications/{oauthApplicationId}/logo`

### `ClerkContracts2.OrganizationDomains`

- `list(_:)`: `GET /v1/organization_domains`

### `ClerkContracts2.OrganizationMemberships`

- `list(_:)`: `GET /v1/organization_memberships`

### `ClerkContracts2.OrganizationPermissions`

- `list(_:)`: `GET /v1/organization_permissions`
- `create(_:)`: `POST /v1/organization_permissions`
- `get(permissionId:)`: `GET /v1/organization_permissions/{permissionId}`
- `update(permissionId:_:)`: `PATCH /v1/organization_permissions/{permissionId}`
- `delete(permissionId:)`: `DELETE /v1/organization_permissions/{permissionId}`

### `ClerkContracts2.OrganizationRoles`

- `list(_:)`: `GET /v1/organization_roles`
- `create(_:)`: `POST /v1/organization_roles`
- `get(organizationRoleId:)`: `GET /v1/organization_roles/{organizationRoleId}`
- `update(organizationRoleId:_:)`: `PATCH /v1/organization_roles/{organizationRoleId}`
- `delete(organizationRoleId:)`: `DELETE /v1/organization_roles/{organizationRoleId}`

### `ClerkContracts2.OrganizationRoles.Permissions`

- `assign(organizationRoleId:permissionId:)`: `POST /v1/organization_roles/{organizationRoleId}/permissions/{permissionId}`
- `remove(organizationRoleId:permissionId:)`: `DELETE /v1/organization_roles/{organizationRoleId}/permissions/{permissionId}`

### `ClerkContracts2.ProxyChecks`

- `create(_:)`: `POST /v1/proxy_checks`

### `ClerkContracts2.RedirectUrls`

- `list(_:)`: `GET /v1/redirect_urls`
- `create(_:)`: `POST /v1/redirect_urls`
- `get(id:)`: `GET /v1/redirect_urls/{id}`
- `delete(id:)`: `DELETE /v1/redirect_urls/{id}`

### `ClerkContracts2.RoleSets`

- `list(_:)`: `GET /v1/role_sets`
- `create(_:)`: `POST /v1/role_sets`
- `get(roleSetKeyOrId:)`: `GET /v1/role_sets/{roleSetKeyOrId}`
- `update(roleSetKeyOrId:_:)`: `PATCH /v1/role_sets/{roleSetKeyOrId}`
- `replace(roleSetKeyOrId:_:)`: `POST /v1/role_sets/{roleSetKeyOrId}/replace`

### `ClerkContracts2.RoleSets.Roles`

- `add(roleSetKeyOrId:_:)`: `POST /v1/role_sets/{roleSetKeyOrId}/roles`

### `ClerkContracts2.RoleSets.Roles.Replace`

- `create(roleSetKeyOrId:_:)`: `POST /v1/role_sets/{roleSetKeyOrId}/roles/replace`

### `ClerkContracts2.SamlConnections`

- `list(_:)`: `GET /v1/saml_connections`
- `create(_:)`: `POST /v1/saml_connections`
- `get(samlConnectionId:)`: `GET /v1/saml_connections/{samlConnectionId}`
- `update(samlConnectionId:_:)`: `PATCH /v1/saml_connections/{samlConnectionId}`
- `delete(samlConnectionId:)`: `DELETE /v1/saml_connections/{samlConnectionId}`

### `ClerkContracts2.ScimDirectories`

- `list(_:)`: `GET /v1/scim_directories`
- `create(_:)`: `POST /v1/scim_directories`
- `get(scimDirectoryId:)`: `GET /v1/scim_directories/{scimDirectoryId}`
- `update(scimDirectoryId:_:)`: `PATCH /v1/scim_directories/{scimDirectoryId}`
- `delete(scimDirectoryId:)`: `DELETE /v1/scim_directories/{scimDirectoryId}`
- `rotateApiKey(scimDirectoryId:)`: `POST /v1/scim_directories/{scimDirectoryId}/rotate_api_key`

### `ClerkContracts2.ScimDirectories.GroupRoleMappings`

- `list(scimDirectoryId:)`: `GET /v1/scim_directories/{scimDirectoryId}/group_role_mappings`
- `create(scimDirectoryId:_:)`: `POST /v1/scim_directories/{scimDirectoryId}/group_role_mappings`
- `replace(scimDirectoryId:_:)`: `PUT /v1/scim_directories/{scimDirectoryId}/group_role_mappings`
- `delete(scimDirectoryId:mappingId:)`: `DELETE /v1/scim_directories/{scimDirectoryId}/group_role_mappings/{mappingId}`

### `ClerkContracts2.SignInTokens`

- `create(_:)`: `POST /v1/sign_in_tokens`
- `revoke(signInTokenId:)`: `POST /v1/sign_in_tokens/{signInTokenId}/revoke`

### `ClerkContracts2.SignUps`

- `get(id:)`: `GET /v1/sign_ups/{id}`
- `update(id:_:)`: `PATCH /v1/sign_ups/{id}`

### `ClerkContracts2.SigningKeys`

- `list(_:)`: `GET /v1/signing_keys`
- `promote(signingKeyId:)`: `POST /v1/signing_keys/{signingKeyId}/promote`
- `rollback(signingKeyId:)`: `POST /v1/signing_keys/{signingKeyId}/rollback`
- `revoke(signingKeyId:)`: `POST /v1/signing_keys/{signingKeyId}/revoke`

### `ClerkContracts2.SsoBypassAllowlistUsers`

- `list(_:)`: `GET /v1/sso_bypass_allowlist_users`
- `create(_:)`: `POST /v1/sso_bypass_allowlist_users`
- `delete(userId:)`: `DELETE /v1/sso_bypass_allowlist_users/{userId}`

### `ClerkContracts2.TestingTokens`

- `create()`: `POST /v1/testing_tokens`

### `ClerkContracts2.WaitlistEntries`

- `list(_:)`: `GET /v1/waitlist_entries`
- `create(_:)`: `POST /v1/waitlist_entries`
- `delete(waitlistEntryId:)`: `DELETE /v1/waitlist_entries/{waitlistEntryId}`
- `invite(waitlistEntryId:_:)`: `POST /v1/waitlist_entries/{waitlistEntryId}/invite`
- `reject(waitlistEntryId:)`: `POST /v1/waitlist_entries/{waitlistEntryId}/reject`

### `ClerkContracts2.WaitlistEntries.Bulk`

- `create(_:)`: `POST /v1/waitlist_entries/bulk`

## Laws

- `Clerk.API.Laws.reads(_:)`

## Left out

- Clerk's other APIs: the Frontend API, the Platform API and the webhooks, which Clerk describes in files of their own.
- Verifying a session token. `clerk.jwks.get()` gives the keys; checking a JSON Web Token with them is not in this package.
- What an error carries beyond the first entry's code and words, such as `meta` and `clerk_trace_id`.

## Notice

`Tests/Fixtures/openapi.yaml` is Clerk's own description of its Backend API, 271 operations, copied unchanged from [clerk/openapi-specs](https://github.com/clerk/openapi-specs/blob/3716b7539205d7581f15688c5ef77cdf9951e574/bapi/2026-11-18.yml). It keeps its own licence, the MIT License in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Clerk, which neither makes nor endorses it.

`Clerk HTTP Client` sends the header `Clerk-API-Version: 2026-11-18`, the version the code is generated from. `swift run --traits Generator "Clerk Generator" generate --description Tests/Fixtures/openapi.yaml` writes the code again, and `coverage` in the place of `generate` lists what is missing.
