#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Okta_Calls_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OktaContracts.API.WellKnown.AppAuthenticatorConfiguration.List.route", expected: 3) {
                Benchmark.consume(OktaContracts.API.WellKnown.AppAuthenticatorConfiguration.List.route)
            }
            Self.record("OktaContracts.API.WellKnown.AppleAppSiteAssociation.Get.route", expected: 3) { Benchmark.consume(OktaContracts.API.WellKnown.AppleAppSiteAssociation.Get.route) }
            Self.record("OktaContracts.API.WellKnown.AssetlinksJson.List.route", expected: 2) { Benchmark.consume(OktaContracts.API.WellKnown.AssetlinksJson.List.route) }
            Self.record("OktaContracts.API.WellKnown.OktaOrganization.Get.route", expected: 3) { Benchmark.consume(OktaContracts.API.WellKnown.OktaOrganization.Get.route) }
            Self.record("OktaContracts.API.WellKnown.SsfConfiguration.Get.route", expected: 3) { Benchmark.consume(OktaContracts.API.WellKnown.SsfConfiguration.Get.route) }
            Self.record("OktaContracts.API.WellKnown.Webauthn.Get.route", expected: 2) { Benchmark.consume(OktaContracts.API.WellKnown.Webauthn.Get.route) }
            Self.record("OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings.Get.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings.Get.route)
            }
            Self.record("OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings.Replace.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.AttackProtection.Api.V1.AuthenticatorSettings.Replace.route)
            }
            Self.record("OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings.Get.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings.Get.route)
            }
            Self.record("OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings.Replace.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.AttackProtection.Api.V1.UserLockoutSettings.Replace.route)
            }
            Self.record("OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle.Activate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle.Activate.Run.route)
            }
            Self.record("OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle.Deactivate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.List.route", expected: 3) {
                Benchmark.consume(OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.List.route)
            }
            Self.record("OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Create.route", expected: 3) {
                Benchmark.consume(OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Create.route)
            }
            Self.record("OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Delete.route", expected: 3) {
                Benchmark.consume(OktaContracts.API.Integrations.Api.V1.ApiServices.Credentials.Secrets.Delete.route)
            }
            Self.record("OktaContracts.API.Integrations.Api.V1.ApiServices.List.route", expected: 2) { Benchmark.consume(OktaContracts.API.Integrations.Api.V1.ApiServices.List.route) }
            Self.record("OktaContracts.API.Integrations.Api.V1.ApiServices.Create.route", expected: 2) { Benchmark.consume(OktaContracts.API.Integrations.Api.V1.ApiServices.Create.route) }
            Self.record("OktaContracts.API.Integrations.Api.V1.ApiServices.Get.route", expected: 2) { Benchmark.consume(OktaContracts.API.Integrations.Api.V1.ApiServices.Get.route) }
            Self.record("OktaContracts.API.Integrations.Api.V1.ApiServices.Delete.route", expected: 2) { Benchmark.consume(OktaContracts.API.Integrations.Api.V1.ApiServices.Delete.route) }
            Self.record("OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.List.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.List.route)
            }
            Self.record("OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.ReplaceClientIdRoleAssignmentIdAppName.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.ReplaceClientIdRoleAssignmentIdAppName.route)
            }
            Self.record("OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.DeleteClientIdRoleAssignmentIdAppName.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.DeleteClientIdRoleAssignmentIdAppName.route)
            }
            Self.record("OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.ReplaceClientIdRoleAssignmentIdAppNameAppId.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.ReplaceClientIdRoleAssignmentIdAppNameAppId.route)
            }
            Self.record("OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.DeleteClientIdRoleAssignmentIdAppNameAppId.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Catalog.Apps.DeleteClientIdRoleAssignmentIdAppNameAppId.route)
            }
            Self.record("OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.List.route", expected: 4) { Benchmark.consume(OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.List.route) }
            Self.record("OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.Replace.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.Replace.route)
            }
            Self.record("OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.Delete.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.Oauth2.V1.Clients.Roles.Targets.Groups.Delete.route)
            }
            Self.record("OktaContracts.API.Oauth2.V1.Clients.Roles.List.route", expected: 3) { Benchmark.consume(OktaContracts.API.Oauth2.V1.Clients.Roles.List.route) }
            Self.record("OktaContracts.API.Oauth2.V1.Clients.Roles.Create.route", expected: 3) { Benchmark.consume(OktaContracts.API.Oauth2.V1.Clients.Roles.Create.route) }
            Self.record("OktaContracts.API.Oauth2.V1.Clients.Roles.Get.route", expected: 3) { Benchmark.consume(OktaContracts.API.Oauth2.V1.Clients.Roles.Get.route) }
            Self.record("OktaContracts.API.Oauth2.V1.Clients.Roles.Delete.route", expected: 3) { Benchmark.consume(OktaContracts.API.Oauth2.V1.Clients.Roles.Delete.route) }
            Self.record("OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.List.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.List.route)
            }
            Self.record("OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Create.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Create.route)
            }
            Self.record("OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Get.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Get.route)
            }
            Self.record("OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Update.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Update.route)
            }
            Self.record("OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Delete.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.PrivilegedAccess.Api.V1.OktaServiceAccounts.Delete.route)
            }
            Self.record("OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.List.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.List.route)
            }
            Self.record("OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Create.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Create.route)
            }
            Self.record("OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Get.route", expected: 4) { Benchmark.consume(OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Get.route) }
            Self.record("OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Update.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Update.route)
            }
            Self.record("OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Delete.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.PrivilegedAccess.Api.V1.ServiceAccounts.Delete.route)
            }
            Self.record("OktaContracts.API.Security.Api.V1.SecurityEvents.Create.route", expected: 2) { Benchmark.consume(OktaContracts.API.Security.Api.V1.SecurityEvents.Create.route) }
            Self.record("OktaContracts.API.WebauthnRegistration.Api.V1.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts.API.WebauthnRegistration.Api.V1.Activate.Run.route) }
            Self.record("OktaContracts.API.WebauthnRegistration.Api.V1.Enroll.Run.route", expected: 3) { Benchmark.consume(OktaContracts.API.WebauthnRegistration.Api.V1.Enroll.Run.route) }
            Self.record("OktaContracts.API.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.WebauthnRegistration.Api.V1.InitiateFulfillmentRequest.Run.route)
            }
            Self.record("OktaContracts.API.WebauthnRegistration.Api.V1.SendPin.Run.route", expected: 3) { Benchmark.consume(OktaContracts.API.WebauthnRegistration.Api.V1.SendPin.Run.route) }
            Self.record("OktaContracts.API.WebauthnRegistration.Api.V1.Users.Enrollments.List.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.WebauthnRegistration.Api.V1.Users.Enrollments.List.route)
            }
            Self.record("OktaContracts.API.WebauthnRegistration.Api.V1.Users.Enrollments.Delete.route", expected: 4) {
                Benchmark.consume(OktaContracts.API.WebauthnRegistration.Api.V1.Users.Enrollments.Delete.route)
            }
            Self.record("OktaContracts.API.WebauthnRegistration.Api.V1.Users.Enrollments.MarkError.route", expected: 5) {
                Benchmark.consume(OktaContracts.API.WebauthnRegistration.Api.V1.Users.Enrollments.MarkError.route)
            }
        }
    }
#endif
