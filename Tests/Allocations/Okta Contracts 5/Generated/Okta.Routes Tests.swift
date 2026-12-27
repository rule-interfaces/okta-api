#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Okta_Contracts_5
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OktaContracts5.Api.V1.PushProviders.List.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.PushProviders.List.route) }
            Self.record("OktaContracts5.Api.V1.PushProviders.Create.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.PushProviders.Create.route) }
            Self.record("OktaContracts5.Api.V1.PushProviders.Get.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.PushProviders.Get.route) }
            Self.record("OktaContracts5.Api.V1.PushProviders.Replace.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.PushProviders.Replace.route) }
            Self.record("OktaContracts5.Api.V1.PushProviders.Delete.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.PushProviders.Delete.route) }
            Self.record("OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications.Get.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications.Get.route)
            }
            Self.record("OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications.Replace.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.RateLimitSettings.AdminNotifications.Replace.route)
            }
            Self.record("OktaContracts5.Api.V1.RateLimitSettings.PerClient.Get.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.RateLimitSettings.PerClient.Get.route) }
            Self.record("OktaContracts5.Api.V1.RateLimitSettings.PerClient.Replace.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.RateLimitSettings.PerClient.Replace.route) }
            Self.record("OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold.Get.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold.Get.route) }
            Self.record("OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold.Replace.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.RateLimitSettings.WarningThreshold.Replace.route)
            }
            Self.record("OktaContracts5.Api.V1.RealmAssignments.Operations.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.RealmAssignments.Operations.List.route) }
            Self.record("OktaContracts5.Api.V1.RealmAssignments.Operations.Create.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.RealmAssignments.Operations.Create.route) }
            Self.record("OktaContracts5.Api.V1.RealmAssignments.Lifecycle.Activate.Run.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.RealmAssignments.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts5.Api.V1.RealmAssignments.Lifecycle.Deactivate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.RealmAssignments.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts5.Api.V1.RealmAssignments.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.RealmAssignments.List.route) }
            Self.record("OktaContracts5.Api.V1.RealmAssignments.Create.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.RealmAssignments.Create.route) }
            Self.record("OktaContracts5.Api.V1.RealmAssignments.Get.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.RealmAssignments.Get.route) }
            Self.record("OktaContracts5.Api.V1.RealmAssignments.Replace.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.RealmAssignments.Replace.route) }
            Self.record("OktaContracts5.Api.V1.RealmAssignments.Delete.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.RealmAssignments.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Realms.List.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Realms.List.route) }
            Self.record("OktaContracts5.Api.V1.Realms.Create.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Realms.Create.route) }
            Self.record("OktaContracts5.Api.V1.Realms.Get.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Realms.Get.route) }
            Self.record("OktaContracts5.Api.V1.Realms.Replace.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Realms.Replace.route) }
            Self.record("OktaContracts5.Api.V1.Realms.Delete.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Realms.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Roles.Subscriptions.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Roles.Subscriptions.List.route) }
            Self.record("OktaContracts5.Api.V1.Roles.Subscriptions.Get.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Roles.Subscriptions.Get.route) }
            Self.record("OktaContracts5.Api.V1.Roles.Subscriptions.Subscribe.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Roles.Subscriptions.Subscribe.route) }
            Self.record("OktaContracts5.Api.V1.Roles.Subscriptions.Unsubscribe.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Roles.Subscriptions.Unsubscribe.route) }
            Self.record("OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle.Activate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle.Activate.Run.route)
            }
            Self.record("OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle.Deactivate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.SecurityEventsProviders.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts5.Api.V1.SecurityEventsProviders.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.SecurityEventsProviders.List.route) }
            Self.record("OktaContracts5.Api.V1.SecurityEventsProviders.Create.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.SecurityEventsProviders.Create.route) }
            Self.record("OktaContracts5.Api.V1.SecurityEventsProviders.Get.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.SecurityEventsProviders.Get.route) }
            Self.record("OktaContracts5.Api.V1.SecurityEventsProviders.Replace.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.SecurityEventsProviders.Replace.route) }
            Self.record("OktaContracts5.Api.V1.SecurityEventsProviders.Delete.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.SecurityEventsProviders.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Sessions.Lifecycle.Refresh.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Sessions.Lifecycle.Refresh.Run.route) }
            Self.record("OktaContracts5.Api.V1.Sessions.Get.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Sessions.Get.route) }
            Self.record("OktaContracts5.Api.V1.Sessions.Delete.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Sessions.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Ssf.Stream.Status.Get.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Ssf.Stream.Status.Get.route) }
            Self.record("OktaContracts5.Api.V1.Ssf.Stream.Verification.Create.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Ssf.Stream.Verification.Create.route) }
            Self.record("OktaContracts5.Api.V1.Ssf.Stream.Get.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Ssf.Stream.Get.route) }
            Self.record("OktaContracts5.Api.V1.Ssf.Stream.Create.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Ssf.Stream.Create.route) }
            Self.record("OktaContracts5.Api.V1.Ssf.Stream.Replace.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Ssf.Stream.Replace.route) }
            Self.record("OktaContracts5.Api.V1.Ssf.Stream.Update.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Ssf.Stream.Update.route) }
            Self.record("OktaContracts5.Api.V1.Ssf.Stream.Delete.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Ssf.Stream.Delete.route) }
            Self.record("OktaContracts5.Api.V1.TelephonyProviders.Lifecycle.Activate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.TelephonyProviders.Lifecycle.Activate.Run.route)
            }
            Self.record("OktaContracts5.Api.V1.TelephonyProviders.Lifecycle.Deactivate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.TelephonyProviders.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts5.Api.V1.TelephonyProviders.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.TelephonyProviders.List.route) }
            Self.record("OktaContracts5.Api.V1.TelephonyProviders.Create.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.TelephonyProviders.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OktaContracts5.Api.V1.TelephonyProviders.Get.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.TelephonyProviders.Get.route) }
            Self.record("OktaContracts5.Api.V1.TelephonyProviders.Update.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.TelephonyProviders.Update.route) }
            Self.record("OktaContracts5.Api.V1.TelephonyProviders.Delete.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.TelephonyProviders.Delete.route) }
            Self.record("OktaContracts5.Api.V1.TelephonyProviders.SetAsPrimary.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.TelephonyProviders.SetAsPrimary.route) }
            Self.record("OktaContracts5.Api.V1.TelephonyProviders.Test.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.TelephonyProviders.Test.route) }
            Self.record("OktaContracts5.Api.V1.Templates.Sms.List.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Templates.Sms.List.route) }
            Self.record("OktaContracts5.Api.V1.Templates.Sms.Create.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Templates.Sms.Create.route) }
            Self.record("OktaContracts5.Api.V1.Templates.Sms.Get.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Templates.Sms.Get.route) }
            Self.record("OktaContracts5.Api.V1.Templates.Sms.Update.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Templates.Sms.Update.route) }
            Self.record("OktaContracts5.Api.V1.Templates.Sms.Replace.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Templates.Sms.Replace.route) }
            Self.record("OktaContracts5.Api.V1.Templates.Sms.Delete.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Templates.Sms.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Threats.Configuration.Get.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Threats.Configuration.Get.route) }
            Self.record("OktaContracts5.Api.V1.Threats.Configuration.Create.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Threats.Configuration.Create.route) }
            Self.record("OktaContracts5.Api.V1.TrustedOrigins.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.TrustedOrigins.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts5.Api.V1.TrustedOrigins.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.TrustedOrigins.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts5.Api.V1.TrustedOrigins.List.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.TrustedOrigins.List.route) }
            Self.record("OktaContracts5.Api.V1.TrustedOrigins.Create.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.TrustedOrigins.Create.route) }
            Self.record("OktaContracts5.Api.V1.TrustedOrigins.Get.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.TrustedOrigins.Get.route) }
            Self.record("OktaContracts5.Api.V1.TrustedOrigins.Replace.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.TrustedOrigins.Replace.route) }
            Self.record("OktaContracts5.Api.V1.TrustedOrigins.Delete.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.TrustedOrigins.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Phone.Create.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Phone.Create.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Tac.Create.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Tac.Create.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.GetUserIdQuery.route", expected: 3) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.GetUserIdQuery.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.GetUserIdEnrollmentId.route", expected: 3) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.GetUserIdEnrollmentId.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Delete.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.AuthenticatorEnrollments.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Users.Classification.Get.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Classification.Get.route) }
            Self.record("OktaContracts5.Api.V1.Users.Classification.Replace.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Classification.Replace.route) }
            Self.record("OktaContracts5.Api.V1.Users.Clients.Grants.List.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Clients.Grants.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Clients.Grants.Delete.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Clients.Grants.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Users.Clients.Tokens.List.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Clients.Tokens.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Clients.Tokens.DeleteUserIdClientId.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.Clients.Tokens.DeleteUserIdClientId.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.Clients.Tokens.Get.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Clients.Tokens.Get.route) }
            Self.record("OktaContracts5.Api.V1.Users.Clients.Tokens.DeleteUserIdClientIdTokenId.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.Clients.Tokens.DeleteUserIdClientIdTokenId.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.Clients.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Clients.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Credentials.ChangePassword.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Credentials.ChangePassword.Run.route) }
            Self.record("OktaContracts5.Api.V1.Users.Credentials.ChangeRecoveryQuestion.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.Credentials.ChangeRecoveryQuestion.Run.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.Credentials.ForgotPassword.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Credentials.ForgotPassword.Run.route) }
            Self.record("OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.Credentials.ForgotPasswordRecoveryQuestion.Run.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.Devices.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Devices.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Factors.Catalog.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Factors.Catalog.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Factors.Questions.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Factors.Questions.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Factors.Lifecycle.Activate.Run.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Factors.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts5.Api.V1.Users.Factors.Transactions.Get.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Factors.Transactions.Get.route) }
            Self.record("OktaContracts5.Api.V1.Users.Factors.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Factors.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Factors.Create.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Factors.Create.route) }
            Self.record("OktaContracts5.Api.V1.Users.Factors.Get.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Factors.Get.route) }
            Self.record("OktaContracts5.Api.V1.Users.Factors.Delete.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Factors.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Users.Factors.Resend.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Factors.Resend.route) }
            Self.record("OktaContracts5.Api.V1.Users.Factors.Verify.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Factors.Verify.route) }
            Self.record("OktaContracts5.Api.V1.Users.Grants.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Grants.List.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("OktaContracts5.Api.V1.Users.Grants.DeleteUserId.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Grants.DeleteUserId.route) }
            Self.record("OktaContracts5.Api.V1.Users.Grants.Get.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Grants.Get.route) }
            Self.record("OktaContracts5.Api.V1.Users.Grants.DeleteUserIdGrantId.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Grants.DeleteUserIdGrantId.route) }
            Self.record("OktaContracts5.Api.V1.Users.Risk.Get.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Risk.Get.route) }
            Self.record("OktaContracts5.Api.V1.Users.Risk.Replace.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Risk.Replace.route) }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Governance.Resources.Get.route", expected: 5) { Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Governance.Resources.Get.route) }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Governance.GetUserIdRoleAssignmentId.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Governance.GetUserIdRoleAssignmentId.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Governance.GetUserIdRoleAssignmentIdGrantId.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Governance.GetUserIdRoleAssignmentIdGrantId.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.List.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.ReplaceUserIdRoleAssignmentId.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.ReplaceUserIdRoleAssignmentId.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.ReplaceUserIdRoleAssignmentIdAppName.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.ReplaceUserIdRoleAssignmentIdAppName.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.DeleteUserIdRoleAssignmentIdAppName.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.DeleteUserIdRoleAssignmentIdAppName.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.ReplaceUserIdRoleAssignmentIdAppNameAppId.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.ReplaceUserIdRoleAssignmentIdAppNameAppId.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.DeleteUserIdRoleAssignmentIdAppNameAppId.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Targets.Catalog.Apps.DeleteUserIdRoleAssignmentIdAppNameAppId.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Targets.Groups.List.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Targets.Groups.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Targets.Groups.Replace.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Targets.Groups.Replace.route) }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Targets.Groups.Delete.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Targets.Groups.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Targets.List.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Targets.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Roles.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Create.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Create.route) }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Get.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Get.route) }
            Self.record("OktaContracts5.Api.V1.Users.Roles.Delete.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Roles.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Users.Sessions.Delete.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Sessions.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Users.Subscriptions.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Subscriptions.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Subscriptions.Get.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Subscriptions.Get.route) }
            Self.record("OktaContracts5.Api.V1.Users.Subscriptions.Subscribe.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Subscriptions.Subscribe.route) }
            Self.record("OktaContracts5.Api.V1.Users.Subscriptions.Unsubscribe.route", expected: 4) { Benchmark.consume(OktaContracts5.Api.V1.Users.Subscriptions.Unsubscribe.route) }
            Self.record("OktaContracts5.Api.V1.Users.AppLinks.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.AppLinks.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Blocks.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Blocks.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Groups.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Groups.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Idps.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Idps.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts5.Api.V1.Users.Lifecycle.ExpirePassword.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Lifecycle.ExpirePassword.Run.route) }
            Self.record("OktaContracts5.Api.V1.Users.Lifecycle.ExpirePasswordWithTempPassword.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts5.Api.V1.Users.Lifecycle.ExpirePasswordWithTempPassword.Run.route)
            }
            Self.record("OktaContracts5.Api.V1.Users.Lifecycle.Reactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Lifecycle.Reactivate.Run.route) }
            Self.record("OktaContracts5.Api.V1.Users.Lifecycle.ResetFactors.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Lifecycle.ResetFactors.Run.route) }
            Self.record("OktaContracts5.Api.V1.Users.Lifecycle.ResetPassword.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Lifecycle.ResetPassword.Run.route) }
            Self.record("OktaContracts5.Api.V1.Users.Lifecycle.Suspend.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Lifecycle.Suspend.Run.route) }
            Self.record("OktaContracts5.Api.V1.Users.Lifecycle.Unlock.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Lifecycle.Unlock.Run.route) }
            Self.record("OktaContracts5.Api.V1.Users.Lifecycle.Unsuspend.Run.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.Lifecycle.Unsuspend.Run.route) }
            Self.record("OktaContracts5.Api.V1.Users.LinkedObjects.Replace.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.LinkedObjects.Replace.route) }
            Self.record("OktaContracts5.Api.V1.Users.LinkedObjects.List.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.LinkedObjects.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.LinkedObjects.Delete.route", expected: 3) { Benchmark.consume(OktaContracts5.Api.V1.Users.LinkedObjects.Delete.route) }
            Self.record("OktaContracts5.Api.V1.Users.List.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Users.List.route) }
            Self.record("OktaContracts5.Api.V1.Users.Create.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Users.Create.route) }
            Self.record("OktaContracts5.Api.V1.Users.Get.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Users.Get.route) }
            Self.record("OktaContracts5.Api.V1.Users.Update.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Users.Update.route) }
            Self.record("OktaContracts5.Api.V1.Users.Replace.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Users.Replace.route) }
            Self.record("OktaContracts5.Api.V1.Users.Delete.route", expected: 2) { Benchmark.consume(OktaContracts5.Api.V1.Users.Delete.route) }
        }
    }
#endif
