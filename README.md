# clerk-api

An unofficial interface for the Clerk API. Not affiliated with Clerk.

Clerk's Backend API in Swift, generated from Clerk's own OpenAPI description.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/clerk-api", branch: "main")`
- `.product(name: "Clerk", package: "clerk-api")`
- `.product(name: "Clerk HTTP Client", package: "clerk-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Clerk Test Support", package: "clerk-api")`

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
