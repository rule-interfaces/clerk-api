#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Clerk_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("ClerkContracts1.Public.Interstitial.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.Public.Interstitial.Get.route) }
            Self.record("ClerkContracts1.Jwks.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.Jwks.Get.route) }
            Self.record("ClerkContracts1.Clients.Verify.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Clients.Verify.Create.route) }
            Self.record("ClerkContracts1.Clients.List.route", expected: 2) { Benchmark.consume(ClerkContracts1.Clients.List.route) }
            Self.record("ClerkContracts1.Clients.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.Clients.Get.route) }
            Self.record("ClerkContracts1.Clients.Revoke.route", expected: 3) { Benchmark.consume(ClerkContracts1.Clients.Revoke.route) }
            Self.record("ClerkContracts1.EmailAddresses.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.EmailAddresses.Create.route) }
            Self.record("ClerkContracts1.EmailAddresses.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.EmailAddresses.Get.route) }
            Self.record("ClerkContracts1.EmailAddresses.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.EmailAddresses.Update.route) }
            Self.record("ClerkContracts1.EmailAddresses.Delete.route", expected: 2) { Benchmark.consume(ClerkContracts1.EmailAddresses.Delete.route) }
            Self.record("ClerkContracts1.EmailAddresses.PrepareVerification.route", expected: 3) { Benchmark.consume(ClerkContracts1.EmailAddresses.PrepareVerification.route) }
            Self.record("ClerkContracts1.EmailAddresses.AttemptVerification.route", expected: 3) { Benchmark.consume(ClerkContracts1.EmailAddresses.AttemptVerification.route) }
            Self.record("ClerkContracts1.Users.EmailAddress.Replace.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.EmailAddress.Replace.route) }
            Self.record("ClerkContracts1.Users.PhoneNumber.Replace.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.PhoneNumber.Replace.route) }
            Self.record("ClerkContracts1.Users.Count.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.Users.Count.Get.route) }
            Self.record("ClerkContracts1.Users.Ban.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Users.Ban.Create.route) }
            Self.record("ClerkContracts1.Users.Unban.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Users.Unban.Create.route) }
            Self.record("ClerkContracts1.Users.ProfileImage.Create.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.ProfileImage.Create.route) }
            Self.record("ClerkContracts1.Users.ProfileImage.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.ProfileImage.Delete.route) }
            Self.record("ClerkContracts1.Users.Metadata.Replace.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Metadata.Replace.route) }
            Self.record("ClerkContracts1.Users.Metadata.Update.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Metadata.Update.route) }
            Self.record("ClerkContracts1.Users.Billing.Subscription.Get.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Billing.Subscription.Get.route) }
            Self.record("ClerkContracts1.Users.Billing.Credits.Get.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Billing.Credits.Get.route) }
            Self.record("ClerkContracts1.Users.Billing.Credits.Create.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Billing.Credits.Create.route) }
            Self.record("ClerkContracts1.Users.OauthAccessTokens.List.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.OauthAccessTokens.List.route) }
            Self.record("ClerkContracts1.Users.OrganizationMemberships.List.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.OrganizationMemberships.List.route) }
            Self.record("ClerkContracts1.Users.OrganizationInvitations.List.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.OrganizationInvitations.List.route) }
            Self.record("ClerkContracts1.Users.Mfa.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Mfa.Delete.route) }
            Self.record("ClerkContracts1.Users.BackupCode.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.BackupCode.Delete.route) }
            Self.record("ClerkContracts1.Users.Passkeys.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Passkeys.Delete.route) }
            Self.record("ClerkContracts1.Users.TrustedDevices.List.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.TrustedDevices.List.route) }
            Self.record("ClerkContracts1.Users.TrustedDevices.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.TrustedDevices.Delete.route) }
            Self.record("ClerkContracts1.Users.BiometricCredentials.List.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.BiometricCredentials.List.route) }
            Self.record("ClerkContracts1.Users.BiometricCredentials.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.BiometricCredentials.Delete.route) }
            Self.record("ClerkContracts1.Users.Web3Wallets.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Web3Wallets.Delete.route) }
            Self.record("ClerkContracts1.Users.Totp.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Totp.Delete.route) }
            Self.record("ClerkContracts1.Users.ExternalAccounts.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.ExternalAccounts.Delete.route) }
            Self.record("ClerkContracts1.Users.Password.SetCompromised.Create.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Password.SetCompromised.Create.route) }
            Self.record("ClerkContracts1.Users.Password.UnsetCompromised.Create.route", expected: 4) { Benchmark.consume(ClerkContracts1.Users.Password.UnsetCompromised.Create.route) }
            Self.record("ClerkContracts1.Users.List.route", expected: 2) { Benchmark.consume(ClerkContracts1.Users.List.route) }
            Self.record("ClerkContracts1.Users.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Users.Create.route) }
            Self.record("ClerkContracts1.Users.Get.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Get.route) }
            Self.record("ClerkContracts1.Users.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.Users.Update.route) }
            Self.record("ClerkContracts1.Users.Delete.route", expected: 2) { Benchmark.consume(ClerkContracts1.Users.Delete.route) }
            Self.record("ClerkContracts1.Users.BanUserId.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.BanUserId.route) }
            Self.record("ClerkContracts1.Users.UnbanUserId.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.UnbanUserId.route) }
            Self.record("ClerkContracts1.Users.Lock.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Lock.route) }
            Self.record("ClerkContracts1.Users.Unlock.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Unlock.route) }
            Self.record("ClerkContracts1.Users.Merge.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.Merge.route) }
            Self.record("ClerkContracts1.Users.RemovePassword.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.RemovePassword.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("ClerkContracts1.Users.VerifyPassword.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.VerifyPassword.route) }
            Self.record("ClerkContracts1.Users.VerifyTotp.route", expected: 3) { Benchmark.consume(ClerkContracts1.Users.VerifyTotp.route) }
            Self.record("ClerkContracts1.PhoneNumbers.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.PhoneNumbers.Create.route) }
            Self.record("ClerkContracts1.PhoneNumbers.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.PhoneNumbers.Get.route) }
            Self.record("ClerkContracts1.PhoneNumbers.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.PhoneNumbers.Update.route) }
            Self.record("ClerkContracts1.PhoneNumbers.Delete.route", expected: 2) { Benchmark.consume(ClerkContracts1.PhoneNumbers.Delete.route) }
            Self.record("ClerkContracts1.PhoneNumbers.PrepareVerification.route", expected: 3) { Benchmark.consume(ClerkContracts1.PhoneNumbers.PrepareVerification.route) }
            Self.record("ClerkContracts1.PhoneNumbers.AttemptVerification.route", expected: 3) { Benchmark.consume(ClerkContracts1.PhoneNumbers.AttemptVerification.route) }
            Self.record("ClerkContracts1.Sessions.Reverifications.Get.route", expected: 3) { Benchmark.consume(ClerkContracts1.Sessions.Reverifications.Get.route) }
            Self.record("ClerkContracts1.Sessions.Tokens.CreateSessionIdRequest.route", expected: 3) { Benchmark.consume(ClerkContracts1.Sessions.Tokens.CreateSessionIdRequest.route) }
            Self.record("ClerkContracts1.Sessions.Tokens.CreateSessionIdTemplateName.route", expected: 3) { Benchmark.consume(ClerkContracts1.Sessions.Tokens.CreateSessionIdTemplateName.route) }
            Self.record("ClerkContracts1.Sessions.List.route", expected: 2) { Benchmark.consume(ClerkContracts1.Sessions.List.route) }
            Self.record("ClerkContracts1.Sessions.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Sessions.Create.route) }
            Self.record("ClerkContracts1.Sessions.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.Sessions.Get.route) }
            Self.record("ClerkContracts1.Sessions.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.Sessions.Update.route) }
            Self.record("ClerkContracts1.Sessions.Refresh.route", expected: 3) { Benchmark.consume(ClerkContracts1.Sessions.Refresh.route) }
            Self.record("ClerkContracts1.Sessions.Revoke.route", expected: 3) { Benchmark.consume(ClerkContracts1.Sessions.Revoke.route) }
            Self.record("ClerkContracts1.Templates.List.route", expected: 2) { Benchmark.consume(ClerkContracts1.Templates.List.route) }
            Self.record("ClerkContracts1.Templates.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.Templates.Get.route) }
            Self.record("ClerkContracts1.Templates.Upsert.route", expected: 2) { Benchmark.consume(ClerkContracts1.Templates.Upsert.route) }
            Self.record("ClerkContracts1.Templates.Revert.route", expected: 3) { Benchmark.consume(ClerkContracts1.Templates.Revert.route) }
            Self.record("ClerkContracts1.Templates.Preview.route", expected: 3) { Benchmark.consume(ClerkContracts1.Templates.Preview.route) }
            Self.record("ClerkContracts1.Templates.ToggleDelivery.route", expected: 3) { Benchmark.consume(ClerkContracts1.Templates.ToggleDelivery.route) }
            Self.record("ClerkContracts1.Invitations.Bulk.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Invitations.Bulk.Create.route) }
            Self.record("ClerkContracts1.Invitations.List.route", expected: 2) { Benchmark.consume(ClerkContracts1.Invitations.List.route) }
            Self.record("ClerkContracts1.Invitations.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Invitations.Create.route) }
            Self.record("ClerkContracts1.Invitations.Delete.route", expected: 2) { Benchmark.consume(ClerkContracts1.Invitations.Delete.route) }
            Self.record("ClerkContracts1.Invitations.Revoke.route", expected: 3) { Benchmark.consume(ClerkContracts1.Invitations.Revoke.route) }
            Self.record("ClerkContracts1.OrganizationInvitations.List.route", expected: 3) { Benchmark.consume(ClerkContracts1.OrganizationInvitations.List.route) }
            Self.record("ClerkContracts1.AllowlistIdentifiers.List.route", expected: 3) { Benchmark.consume(ClerkContracts1.AllowlistIdentifiers.List.route) }
            Self.record("ClerkContracts1.AllowlistIdentifiers.Create.route", expected: 3) { Benchmark.consume(ClerkContracts1.AllowlistIdentifiers.Create.route) }
            Self.record("ClerkContracts1.AllowlistIdentifiers.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.AllowlistIdentifiers.Delete.route) }
            Self.record("ClerkContracts1.BlocklistIdentifiers.List.route", expected: 3) { Benchmark.consume(ClerkContracts1.BlocklistIdentifiers.List.route) }
            Self.record("ClerkContracts1.BlocklistIdentifiers.Create.route", expected: 3) { Benchmark.consume(ClerkContracts1.BlocklistIdentifiers.Create.route) }
            Self.record("ClerkContracts1.BlocklistIdentifiers.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.BlocklistIdentifiers.Delete.route) }
            Self.record("ClerkContracts1.BetaFeatures.InstanceSettings.Update.route", expected: 3) { Benchmark.consume(ClerkContracts1.BetaFeatures.InstanceSettings.Update.route) }
            Self.record("ClerkContracts1.BetaFeatures.Domain.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.BetaFeatures.Domain.Update.route) }
            Self.record("ClerkContracts1.ActorTokens.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.ActorTokens.Create.route) }
            Self.record("ClerkContracts1.ActorTokens.Revoke.route", expected: 3) { Benchmark.consume(ClerkContracts1.ActorTokens.Revoke.route) }
            Self.record("ClerkContracts1.Domains.List.route", expected: 2) { Benchmark.consume(ClerkContracts1.Domains.List.route) }
            Self.record("ClerkContracts1.Domains.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Domains.Create.route) }
            Self.record("ClerkContracts1.Domains.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.Domains.Update.route) }
            Self.record("ClerkContracts1.Domains.Delete.route", expected: 2) { Benchmark.consume(ClerkContracts1.Domains.Delete.route) }
            Self.record("ClerkContracts1.Instance.Restrictions.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.Instance.Restrictions.Update.route) }
            Self.record("ClerkContracts1.Instance.Protect.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.Instance.Protect.Get.route) }
            Self.record("ClerkContracts1.Instance.Protect.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.Instance.Protect.Update.route) }
            Self.record("ClerkContracts1.Instance.Communication.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.Instance.Communication.Get.route) }
            Self.record("ClerkContracts1.Instance.Communication.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.Instance.Communication.Update.route) }
            Self.record("ClerkContracts1.Instance.OauthApplicationSettings.Get.route", expected: 3) { Benchmark.consume(ClerkContracts1.Instance.OauthApplicationSettings.Get.route) }
            Self.record("ClerkContracts1.Instance.OauthApplicationSettings.Update.route", expected: 3) { Benchmark.consume(ClerkContracts1.Instance.OauthApplicationSettings.Update.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("ClerkContracts1.Instance.ChangeDomain.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Instance.ChangeDomain.Create.route) }
            Self.record("ClerkContracts1.Instance.OrganizationSettings.Get.route", expected: 3) { Benchmark.consume(ClerkContracts1.Instance.OrganizationSettings.Get.route) }
            Self.record("ClerkContracts1.Instance.OrganizationSettings.Update.route", expected: 3) { Benchmark.consume(ClerkContracts1.Instance.OrganizationSettings.Update.route) }
            Self.record("ClerkContracts1.Instance.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.Instance.Get.route) }
            Self.record("ClerkContracts1.Instance.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.Instance.Update.route) }
            Self.record("ClerkContracts1.Webhooks.Svix.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Webhooks.Svix.Create.route) }
            Self.record("ClerkContracts1.Webhooks.Svix.Delete.route", expected: 2) { Benchmark.consume(ClerkContracts1.Webhooks.Svix.Delete.route) }
            Self.record("ClerkContracts1.Webhooks.SvixUrl.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Webhooks.SvixUrl.Create.route) }
            Self.record("ClerkContracts1.JwtTemplates.List.route", expected: 2) { Benchmark.consume(ClerkContracts1.JwtTemplates.List.route) }
            Self.record("ClerkContracts1.JwtTemplates.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.JwtTemplates.Create.route) }
            Self.record("ClerkContracts1.JwtTemplates.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.JwtTemplates.Get.route) }
            Self.record("ClerkContracts1.JwtTemplates.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.JwtTemplates.Update.route) }
            Self.record("ClerkContracts1.JwtTemplates.Delete.route", expected: 2) { Benchmark.consume(ClerkContracts1.JwtTemplates.Delete.route) }
            Self.record("ClerkContracts1.Machines.SecretKey.Rotate.Create.route", expected: 3) { Benchmark.consume(ClerkContracts1.Machines.SecretKey.Rotate.Create.route) }
            Self.record("ClerkContracts1.Machines.SecretKey.Get.route", expected: 3) { Benchmark.consume(ClerkContracts1.Machines.SecretKey.Get.route) }
            Self.record("ClerkContracts1.Machines.Scopes.Create.route", expected: 3) { Benchmark.consume(ClerkContracts1.Machines.Scopes.Create.route) }
            Self.record("ClerkContracts1.Machines.Scopes.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Machines.Scopes.Delete.route) }
            Self.record("ClerkContracts1.Machines.List.route", expected: 2) { Benchmark.consume(ClerkContracts1.Machines.List.route) }
            Self.record("ClerkContracts1.Machines.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Machines.Create.route) }
            Self.record("ClerkContracts1.Machines.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.Machines.Get.route) }
            Self.record("ClerkContracts1.Machines.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.Machines.Update.route) }
            Self.record("ClerkContracts1.Machines.Delete.route", expected: 2) { Benchmark.consume(ClerkContracts1.Machines.Delete.route) }
            Self.record("ClerkContracts1.Organizations.Metadata.Replace.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Metadata.Replace.route) }
            Self.record("ClerkContracts1.Organizations.Metadata.Update.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Metadata.Update.route) }
            Self.record("ClerkContracts1.Organizations.Logo.Replace.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Logo.Replace.route) }
            Self.record("ClerkContracts1.Organizations.Logo.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Logo.Delete.route) }
            Self.record("ClerkContracts1.Organizations.Billing.Subscription.Get.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Billing.Subscription.Get.route) }
            Self.record("ClerkContracts1.Organizations.Billing.Credits.Get.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Billing.Credits.Get.route) }
            Self.record("ClerkContracts1.Organizations.Billing.Credits.Create.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Billing.Credits.Create.route) }
            Self.record("ClerkContracts1.Organizations.Invitations.Bulk.Create.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Invitations.Bulk.Create.route) }
            Self.record("ClerkContracts1.Organizations.Invitations.Pending.List.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Invitations.Pending.List.route) }
            Self.record("ClerkContracts1.Organizations.Invitations.List.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Invitations.List.route) }
            Self.record("ClerkContracts1.Organizations.Invitations.Create.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Invitations.Create.route) }
            Self.record("ClerkContracts1.Organizations.Invitations.Get.route", expected: 4) { Benchmark.consume(ClerkContracts1.Organizations.Invitations.Get.route) }
            Self.record("ClerkContracts1.Organizations.Invitations.Revoke.route", expected: 4) { Benchmark.consume(ClerkContracts1.Organizations.Invitations.Revoke.route) }
            Self.record("ClerkContracts1.Organizations.Memberships.Metadata.Update.route", expected: 4) { Benchmark.consume(ClerkContracts1.Organizations.Memberships.Metadata.Update.route) }
            Self.record("ClerkContracts1.Organizations.Memberships.List.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Memberships.List.route) }
            Self.record("ClerkContracts1.Organizations.Memberships.Create.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Memberships.Create.route) }
            Self.record("ClerkContracts1.Organizations.Memberships.Update.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Memberships.Update.route) }
            Self.record("ClerkContracts1.Organizations.Memberships.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Memberships.Delete.route) }
            Self.record("ClerkContracts1.Organizations.Domains.List.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Domains.List.route) }
            Self.record("ClerkContracts1.Organizations.Domains.Create.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Domains.Create.route) }
            Self.record("ClerkContracts1.Organizations.Domains.Update.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Domains.Update.route) }
            Self.record("ClerkContracts1.Organizations.Domains.Delete.route", expected: 3) { Benchmark.consume(ClerkContracts1.Organizations.Domains.Delete.route) }
            Self.record("ClerkContracts1.Organizations.Domains.VerifyOwnership.route", expected: 4) { Benchmark.consume(ClerkContracts1.Organizations.Domains.VerifyOwnership.route) }
            Self.record("ClerkContracts1.Organizations.List.route", expected: 2) { Benchmark.consume(ClerkContracts1.Organizations.List.route) }
            Self.record("ClerkContracts1.Organizations.Create.route", expected: 2) { Benchmark.consume(ClerkContracts1.Organizations.Create.route) }
            Self.record("ClerkContracts1.Organizations.Get.route", expected: 2) { Benchmark.consume(ClerkContracts1.Organizations.Get.route) }
            Self.record("ClerkContracts1.Organizations.Update.route", expected: 2) { Benchmark.consume(ClerkContracts1.Organizations.Update.route) }
            Self.record("ClerkContracts1.Organizations.Delete.route", expected: 2) { Benchmark.consume(ClerkContracts1.Organizations.Delete.route) }
        }
    }
#endif
