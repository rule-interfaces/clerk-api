#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Clerk_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ClerkContracts2.OrganizationRoles.Permissions.Assign.route", expected: 4) { Benchmark.consume(ClerkContracts2.OrganizationRoles.Permissions.Assign.route) }
            Self.record("ClerkContracts2.OrganizationRoles.Permissions.Remove.route", expected: 4) { Benchmark.consume(ClerkContracts2.OrganizationRoles.Permissions.Remove.route) }
            Self.record("ClerkContracts2.OrganizationRoles.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.OrganizationRoles.List.route) }
            Self.record("ClerkContracts2.OrganizationRoles.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.OrganizationRoles.Create.route) }
            Self.record("ClerkContracts2.OrganizationRoles.Get.route", expected: 3) { Benchmark.consume(ClerkContracts2.OrganizationRoles.Get.route) }
            Self.record("ClerkContracts2.OrganizationRoles.Update.route", expected: 3) { Benchmark.consume(ClerkContracts2.OrganizationRoles.Update.route) }
            Self.record("ClerkContracts2.OrganizationRoles.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts2.OrganizationRoles.Delete.route) }
            Self.record("ClerkContracts2.OrganizationDomains.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.OrganizationDomains.List.route) }
            Self.record("ClerkContracts2.ProxyChecks.Create.route", expected: 2) { Benchmark.consume(ClerkContracts2.ProxyChecks.Create.route) }
            Self.record("ClerkContracts2.RedirectUrls.List.route", expected: 2) { Benchmark.consume(ClerkContracts2.RedirectUrls.List.route) }
            Self.record("ClerkContracts2.RedirectUrls.Create.route", expected: 2) { Benchmark.consume(ClerkContracts2.RedirectUrls.Create.route) }
            Self.record("ClerkContracts2.RedirectUrls.Get.route", expected: 2) { Benchmark.consume(ClerkContracts2.RedirectUrls.Get.route) }
            Self.record("ClerkContracts2.RedirectUrls.Delete.route", expected: 2) { Benchmark.consume(ClerkContracts2.RedirectUrls.Delete.route) }
            Self.record("ClerkContracts2.SignInTokens.Create.route", expected: 2) { Benchmark.consume(ClerkContracts2.SignInTokens.Create.route) }
            Self.record("ClerkContracts2.SignInTokens.Revoke.route", expected: 3) { Benchmark.consume(ClerkContracts2.SignInTokens.Revoke.route) }
            Self.record("ClerkContracts2.SignUps.Get.route", expected: 2) { Benchmark.consume(ClerkContracts2.SignUps.Get.route) }
            Self.record("ClerkContracts2.SignUps.Update.route", expected: 2) { Benchmark.consume(ClerkContracts2.SignUps.Update.route) }
            Self.record("ClerkContracts2.OauthApplications.Logo.Replace.route", expected: 4) { Benchmark.consume(ClerkContracts2.OauthApplications.Logo.Replace.route) }
            Self.record("ClerkContracts2.OauthApplications.AccessTokens.Verify.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.OauthApplications.AccessTokens.Verify.Create.route) }
            Self.record("ClerkContracts2.OauthApplications.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.OauthApplications.List.route) }
            Self.record("ClerkContracts2.OauthApplications.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.OauthApplications.Create.route) }
            Self.record("ClerkContracts2.OauthApplications.Get.route", expected: 3) { Benchmark.consume(ClerkContracts2.OauthApplications.Get.route) }
            Self.record("ClerkContracts2.OauthApplications.Update.route", expected: 3) { Benchmark.consume(ClerkContracts2.OauthApplications.Update.route) }
            Self.record("ClerkContracts2.OauthApplications.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts2.OauthApplications.Delete.route) }
            Self.record("ClerkContracts2.OauthApplications.RotateSecret.route", expected: 4) { Benchmark.consume(ClerkContracts2.OauthApplications.RotateSecret.route) }
            Self.record("ClerkContracts2.OauthApplications.RevokeToken.route", expected: 4) { Benchmark.consume(ClerkContracts2.OauthApplications.RevokeToken.route) }
            Self.record("ClerkContracts2.SamlConnections.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.SamlConnections.List.route) }
            Self.record("ClerkContracts2.SamlConnections.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.SamlConnections.Create.route) }
            Self.record("ClerkContracts2.SamlConnections.Get.route", expected: 3) { Benchmark.consume(ClerkContracts2.SamlConnections.Get.route) }
            Self.record("ClerkContracts2.SamlConnections.Update.route", expected: 3) { Benchmark.consume(ClerkContracts2.SamlConnections.Update.route) }
            Self.record("ClerkContracts2.SamlConnections.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts2.SamlConnections.Delete.route) }
            Self.record("ClerkContracts2.EnterpriseConnections.TestRuns.List.route", expected: 4) { Benchmark.consume(ClerkContracts2.EnterpriseConnections.TestRuns.List.route) }
            Self.record("ClerkContracts2.EnterpriseConnections.TestRuns.Create.route", expected: 4) { Benchmark.consume(ClerkContracts2.EnterpriseConnections.TestRuns.Create.route) }
            Self.record("ClerkContracts2.EnterpriseConnections.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.EnterpriseConnections.List.route) }
            Self.record("ClerkContracts2.EnterpriseConnections.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.EnterpriseConnections.Create.route) }
            Self.record("ClerkContracts2.EnterpriseConnections.Get.route", expected: 3) { Benchmark.consume(ClerkContracts2.EnterpriseConnections.Get.route) }
            Self.record("ClerkContracts2.EnterpriseConnections.Update.route", expected: 3) { Benchmark.consume(ClerkContracts2.EnterpriseConnections.Update.route) }
            Self.record("ClerkContracts2.EnterpriseConnections.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts2.EnterpriseConnections.Delete.route) }
            Self.record("ClerkContracts2.SsoBypassAllowlistUsers.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.SsoBypassAllowlistUsers.List.route) }
            Self.record("ClerkContracts2.SsoBypassAllowlistUsers.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.SsoBypassAllowlistUsers.Create.route) }
            Self.record("ClerkContracts2.SsoBypassAllowlistUsers.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts2.SsoBypassAllowlistUsers.Delete.route) }
            Self.record("ClerkContracts2.TestingTokens.Create.route", expected: 2) { Benchmark.consume(ClerkContracts2.TestingTokens.Create.route) }
            Self.record("ClerkContracts2.Agents.Tasks.Create.route", expected: 2) { Benchmark.consume(ClerkContracts2.Agents.Tasks.Create.route) }
            Self.record("ClerkContracts2.Agents.Tasks.Revoke.route", expected: 3) { Benchmark.consume(ClerkContracts2.Agents.Tasks.Revoke.route) }
            Self.record("ClerkContracts2.OrganizationMemberships.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.OrganizationMemberships.List.route) }
            Self.record("ClerkContracts2.WaitlistEntries.Bulk.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.WaitlistEntries.Bulk.Create.route) }
            Self.record("ClerkContracts2.WaitlistEntries.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.WaitlistEntries.List.route) }
            Self.record("ClerkContracts2.WaitlistEntries.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.WaitlistEntries.Create.route) }
            Self.record("ClerkContracts2.WaitlistEntries.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts2.WaitlistEntries.Delete.route) }
            Self.record("ClerkContracts2.WaitlistEntries.Invite.route", expected: 4) { Benchmark.consume(ClerkContracts2.WaitlistEntries.Invite.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ClerkContracts2.WaitlistEntries.Reject.route", expected: 4) { Benchmark.consume(ClerkContracts2.WaitlistEntries.Reject.route) }
            Self.record("ClerkContracts2.Billing.Plans.List.route", expected: 2) { Benchmark.consume(ClerkContracts2.Billing.Plans.List.route) }
            Self.record("ClerkContracts2.Billing.Prices.List.route", expected: 2) { Benchmark.consume(ClerkContracts2.Billing.Prices.List.route) }
            Self.record("ClerkContracts2.Billing.Prices.Create.route", expected: 2) { Benchmark.consume(ClerkContracts2.Billing.Prices.Create.route) }
            Self.record("ClerkContracts2.Billing.SubscriptionItems.Discounts.Create.route", expected: 4) { Benchmark.consume(ClerkContracts2.Billing.SubscriptionItems.Discounts.Create.route) }
            Self.record("ClerkContracts2.Billing.SubscriptionItems.Discounts.Delete.route", expected: 4) { Benchmark.consume(ClerkContracts2.Billing.SubscriptionItems.Discounts.Delete.route) }
            Self.record("ClerkContracts2.Billing.SubscriptionItems.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.Billing.SubscriptionItems.List.route) }
            Self.record("ClerkContracts2.Billing.SubscriptionItems.Cancel.route", expected: 3) { Benchmark.consume(ClerkContracts2.Billing.SubscriptionItems.Cancel.route) }
            Self.record("ClerkContracts2.Billing.SubscriptionItems.ExtendFreeTrial.route", expected: 4) { Benchmark.consume(ClerkContracts2.Billing.SubscriptionItems.ExtendFreeTrial.route) }
            Self.record("ClerkContracts2.Billing.SubscriptionItems.PriceTransition.route", expected: 4) { Benchmark.consume(ClerkContracts2.Billing.SubscriptionItems.PriceTransition.route) }
            Self.record("ClerkContracts2.Billing.Statements.PaymentAttempts.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.Billing.Statements.PaymentAttempts.List.route) }
            Self.record("ClerkContracts2.Billing.Statements.List.route", expected: 2) { Benchmark.consume(ClerkContracts2.Billing.Statements.List.route) }
            Self.record("ClerkContracts2.Billing.Statements.Get.route", expected: 2) { Benchmark.consume(ClerkContracts2.Billing.Statements.Get.route) }
            Self.record("ClerkContracts2.OrganizationPermissions.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.OrganizationPermissions.List.route) }
            Self.record("ClerkContracts2.OrganizationPermissions.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.OrganizationPermissions.Create.route) }
            Self.record("ClerkContracts2.OrganizationPermissions.Get.route", expected: 3) { Benchmark.consume(ClerkContracts2.OrganizationPermissions.Get.route) }
            Self.record("ClerkContracts2.OrganizationPermissions.Update.route", expected: 3) { Benchmark.consume(ClerkContracts2.OrganizationPermissions.Update.route) }
            Self.record("ClerkContracts2.OrganizationPermissions.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts2.OrganizationPermissions.Delete.route) }
            Self.record("ClerkContracts2.RoleSets.Roles.Replace.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.RoleSets.Roles.Replace.Create.route) }
            Self.record("ClerkContracts2.RoleSets.Roles.Add.route", expected: 3) { Benchmark.consume(ClerkContracts2.RoleSets.Roles.Add.route) }
            Self.record("ClerkContracts2.RoleSets.List.route", expected: 2) { Benchmark.consume(ClerkContracts2.RoleSets.List.route) }
            Self.record("ClerkContracts2.RoleSets.Create.route", expected: 2) { Benchmark.consume(ClerkContracts2.RoleSets.Create.route) }
            Self.record("ClerkContracts2.RoleSets.Get.route", expected: 2) { Benchmark.consume(ClerkContracts2.RoleSets.Get.route) }
            Self.record("ClerkContracts2.RoleSets.Update.route", expected: 2) { Benchmark.consume(ClerkContracts2.RoleSets.Update.route) }
            Self.record("ClerkContracts2.RoleSets.Replace.route", expected: 3) { Benchmark.consume(ClerkContracts2.RoleSets.Replace.route) }
            Self.record("ClerkContracts2.Logs.Schemas.Get.route", expected: 2) { Benchmark.consume(ClerkContracts2.Logs.Schemas.Get.route) }
            Self.record("ClerkContracts2.Logs.Types.List.route", expected: 2) { Benchmark.consume(ClerkContracts2.Logs.Types.List.route) }
            Self.record("ClerkContracts2.Logs.Groups.Events.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.Logs.Groups.Events.List.route) }
            Self.record("ClerkContracts2.Logs.List.route", expected: 2) { Benchmark.consume(ClerkContracts2.Logs.List.route) }
            Self.record("ClerkContracts2.Logs.Get.route", expected: 3) { Benchmark.consume(ClerkContracts2.Logs.Get.route) }
            Self.record("ClerkContracts2.ScimDirectories.GroupRoleMappings.List.route", expected: 4) { Benchmark.consume(ClerkContracts2.ScimDirectories.GroupRoleMappings.List.route) }
            Self.record("ClerkContracts2.ScimDirectories.GroupRoleMappings.Create.route", expected: 4) { Benchmark.consume(ClerkContracts2.ScimDirectories.GroupRoleMappings.Create.route) }
            Self.record("ClerkContracts2.ScimDirectories.GroupRoleMappings.Replace.route", expected: 4) { Benchmark.consume(ClerkContracts2.ScimDirectories.GroupRoleMappings.Replace.route) }
            Self.record("ClerkContracts2.ScimDirectories.GroupRoleMappings.Delete.route", expected: 4) { Benchmark.consume(ClerkContracts2.ScimDirectories.GroupRoleMappings.Delete.route) }
            Self.record("ClerkContracts2.ScimDirectories.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.ScimDirectories.List.route) }
            Self.record("ClerkContracts2.ScimDirectories.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.ScimDirectories.Create.route) }
            Self.record("ClerkContracts2.ScimDirectories.Get.route", expected: 3) { Benchmark.consume(ClerkContracts2.ScimDirectories.Get.route) }
            Self.record("ClerkContracts2.ScimDirectories.Update.route", expected: 3) { Benchmark.consume(ClerkContracts2.ScimDirectories.Update.route) }
            Self.record("ClerkContracts2.ScimDirectories.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts2.ScimDirectories.Delete.route) }
            Self.record("ClerkContracts2.ScimDirectories.RotateApiKey.route", expected: 4) { Benchmark.consume(ClerkContracts2.ScimDirectories.RotateApiKey.route) }
            Self.record("ClerkContracts2.Directories.Groups.Members.List.route", expected: 4) { Benchmark.consume(ClerkContracts2.Directories.Groups.Members.List.route) }
            Self.record("ClerkContracts2.Directories.Groups.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.Directories.Groups.List.route) }
            Self.record("ClerkContracts2.Directories.Groups.Get.route", expected: 3) { Benchmark.consume(ClerkContracts2.Directories.Groups.Get.route) }
            Self.record("ClerkContracts2.Directories.GroupRoleMappings.List.route", expected: 3) { Benchmark.consume(ClerkContracts2.Directories.GroupRoleMappings.List.route) }
            Self.record("ClerkContracts2.Directories.GroupRoleMappings.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.Directories.GroupRoleMappings.Create.route) }
            Self.record("ClerkContracts2.Directories.GroupRoleMappings.Replace.route", expected: 3) { Benchmark.consume(ClerkContracts2.Directories.GroupRoleMappings.Replace.route) }
            Self.record("ClerkContracts2.Directories.GroupRoleMappings.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts2.Directories.GroupRoleMappings.Delete.route) }
            Self.record("ClerkContracts2.Directories.List.route", expected: 2) { Benchmark.consume(ClerkContracts2.Directories.List.route) }
            Self.record("ClerkContracts2.Directories.Create.route", expected: 2) { Benchmark.consume(ClerkContracts2.Directories.Create.route) }
            Self.record("ClerkContracts2.Directories.Get.route", expected: 2) { Benchmark.consume(ClerkContracts2.Directories.Get.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("ClerkContracts2.Directories.Update.route", expected: 2) { Benchmark.consume(ClerkContracts2.Directories.Update.route) }
            Self.record("ClerkContracts2.Directories.Delete.route", expected: 2) { Benchmark.consume(ClerkContracts2.Directories.Delete.route) }
            Self.record("ClerkContracts2.Directories.RotateApiKey.route", expected: 3) { Benchmark.consume(ClerkContracts2.Directories.RotateApiKey.route) }
            Self.record("ClerkContracts2.SigningKeys.List.route", expected: 2) { Benchmark.consume(ClerkContracts2.SigningKeys.List.route) }
            Self.record("ClerkContracts2.SigningKeys.Promote.route", expected: 3) { Benchmark.consume(ClerkContracts2.SigningKeys.Promote.route) }
            Self.record("ClerkContracts2.SigningKeys.Rollback.route", expected: 3) { Benchmark.consume(ClerkContracts2.SigningKeys.Rollback.route) }
            Self.record("ClerkContracts2.SigningKeys.Revoke.route", expected: 3) { Benchmark.consume(ClerkContracts2.SigningKeys.Revoke.route) }
            Self.record("ClerkContracts2.AdminPortalLinkTokens.Create.route", expected: 3) { Benchmark.consume(ClerkContracts2.AdminPortalLinkTokens.Create.route) }
            Self.record("ClerkContracts2.AdminPortalLinkTokens.Revoke.route", expected: 4) { Benchmark.consume(ClerkContracts2.AdminPortalLinkTokens.Revoke.route) }
            Self.record("ClerkContracts2.ApiKeys.Secret.Get.route", expected: 3) { Benchmark.consume(ClerkContracts2.ApiKeys.Secret.Get.route) }
            Self.record("ClerkContracts2.ApiKeys.Verify.Create.route", expected: 2) { Benchmark.consume(ClerkContracts2.ApiKeys.Verify.Create.route) }
            Self.record("ClerkContracts2.ApiKeys.List.route", expected: 2) { Benchmark.consume(ClerkContracts2.ApiKeys.List.route) }
            Self.record("ClerkContracts2.ApiKeys.Create.route", expected: 2) { Benchmark.consume(ClerkContracts2.ApiKeys.Create.route) }
            Self.record("ClerkContracts2.ApiKeys.Get.route", expected: 2) { Benchmark.consume(ClerkContracts2.ApiKeys.Get.route) }
            Self.record("ClerkContracts2.ApiKeys.Update.route", expected: 2) { Benchmark.consume(ClerkContracts2.ApiKeys.Update.route) }
            Self.record("ClerkContracts2.ApiKeys.Delete.route", expected: 2) { Benchmark.consume(ClerkContracts2.ApiKeys.Delete.route) }
            Self.record("ClerkContracts2.ApiKeys.Revoke.route", expected: 3) { Benchmark.consume(ClerkContracts2.ApiKeys.Revoke.route) }
            Self.record("ClerkContracts2.M2mTokens.Verify.Create.route", expected: 2) { Benchmark.consume(ClerkContracts2.M2mTokens.Verify.Create.route) }
            Self.record("ClerkContracts2.M2mTokens.List.route", expected: 2) { Benchmark.consume(ClerkContracts2.M2mTokens.List.route) }
            Self.record("ClerkContracts2.M2mTokens.Create.route", expected: 2) { Benchmark.consume(ClerkContracts2.M2mTokens.Create.route) }
            Self.record("ClerkContracts2.M2mTokens.Revoke.route", expected: 3) { Benchmark.consume(ClerkContracts2.M2mTokens.Revoke.route) }
        }
    }
#endif
