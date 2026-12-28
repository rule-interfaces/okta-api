#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Okta_Contracts_1
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.Settings.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.Settings.Get.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.Settings.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.Settings.Create.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.List.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.Create.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.Get.route", expected: 4) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.Get.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.Update.route", expected: 4) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.Update.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.Delete.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.Delete.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.Activate.route", expected: 4) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.Activate.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.Deactivate.route", expected: 4) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.Deactivate.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.Pause.route", expected: 4) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.Pause.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.Resume.route", expected: 4) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.Resume.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.Retry.route", expected: 4) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.Retry.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.Updates.Stop.route", expected: 4) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.Updates.Stop.route) }
            Self.record("OktaContracts1.Api.V1.AgentPools.List.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.AgentPools.List.route) }
            Self.record("OktaContracts1.Api.V1.ApiTokens.Current.Delete.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.ApiTokens.Current.Delete.route) }
            Self.record("OktaContracts1.Api.V1.ApiTokens.List.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.ApiTokens.List.route) }
            Self.record("OktaContracts1.Api.V1.ApiTokens.Get.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.ApiTokens.Get.route) }
            Self.record("OktaContracts1.Api.V1.ApiTokens.Replace.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.ApiTokens.Replace.route) }
            Self.record("OktaContracts1.Api.V1.ApiTokens.Delete.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.ApiTokens.Delete.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Connections.Default.Jwks.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Connections.Default.Jwks.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle.Activate.Run.route", expected: 3) {
                Benchmark.consume(OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle.Activate.Run.route)
            }
            Self.record("OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle.Deactivate.Run.route", expected: 3) {
                Benchmark.consume(OktaContracts1.Api.V1.Apps.Connections.Default.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts1.Api.V1.Apps.Connections.Default.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Connections.Default.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Connections.Default.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Connections.Default.Create.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle.Publish.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle.Publish.Run.route)
            }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle.Publish.PkixCert.route", expected: 4) {
                Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle.Publish.PkixCert.route)
            }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle.Publish.PemFile.route", expected: 4) {
                Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Csrs.Lifecycle.Publish.PemFile.route)
            }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Csrs.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Csrs.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Csrs.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Csrs.Create.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Csrs.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Csrs.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Csrs.Delete.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Csrs.Delete.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Activate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Activate.Run.route)
            }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Deactivate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Jwks.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Jwks.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Jwks.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Jwks.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Jwks.Create.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Jwks.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Jwks.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Jwks.Delete.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Jwks.Delete.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Keys.Generate.Run.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Keys.Generate.Run.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Keys.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Keys.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Keys.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Keys.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Keys.Clone.route", expected: 4) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Keys.Clone.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Secrets.Lifecycle.Activate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Secrets.Lifecycle.Activate.Run.route)
            }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Secrets.Lifecycle.Deactivate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Secrets.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Secrets.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Secrets.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Secrets.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Secrets.Create.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Secrets.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Secrets.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Credentials.Secrets.Delete.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Credentials.Secrets.Delete.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Features.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Features.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Features.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Features.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Features.Replace.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Features.Replace.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OktaContracts1.Api.V1.Apps.FederatedClaims.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.FederatedClaims.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.FederatedClaims.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.FederatedClaims.Create.route) }
            Self.record("OktaContracts1.Api.V1.Apps.FederatedClaims.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.FederatedClaims.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.FederatedClaims.Replace.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.FederatedClaims.Replace.route) }
            Self.record("OktaContracts1.Api.V1.Apps.FederatedClaims.Delete.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.FederatedClaims.Delete.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Grants.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Grants.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Grants.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Grants.Create.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Grants.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Grants.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Grants.Delete.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Grants.Delete.route) }
            Self.record("OktaContracts1.Api.V1.Apps.GroupPush.Mappings.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.GroupPush.Mappings.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Create.route) }
            Self.record("OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Update.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Update.route) }
            Self.record("OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Delete.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.GroupPush.Mappings.Delete.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Groups.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Groups.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Groups.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Groups.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Groups.Replace.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Groups.Replace.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Groups.Update.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Groups.Update.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Groups.Delete.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Groups.Delete.route) }
            Self.record("OktaContracts1.Api.V1.Apps.InterclientAllowedApps.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.InterclientAllowedApps.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.InterclientAllowedApps.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.InterclientAllowedApps.Create.route) }
            Self.record("OktaContracts1.Api.V1.Apps.InterclientAllowedApps.Delete.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.InterclientAllowedApps.Delete.route) }
            Self.record("OktaContracts1.Api.V1.Apps.InterclientTargetApps.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.InterclientTargetApps.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Policies.Replace.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Policies.Replace.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Sso.Saml.Metadata.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Sso.Saml.Metadata.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Tokens.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Tokens.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Tokens.DeleteAppId.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Tokens.DeleteAppId.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Tokens.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Tokens.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Tokens.DeleteAppIdTokenId.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Tokens.DeleteAppIdTokenId.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Users.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Users.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Users.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Users.Create.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Users.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Users.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Users.Update.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Users.Update.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Users.Delete.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Users.Delete.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Oauth2.Callback.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Oauth2.Callback.Create.route) }
            Self.record("OktaContracts1.Api.V1.Apps.List.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.Apps.List.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Create.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Create.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Get.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Get.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Replace.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Replace.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Delete.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Delete.route) }
            Self.record("OktaContracts1.Api.V1.Apps.Logo.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Apps.Logo.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Aaguids.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Aaguids.List.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Aaguids.Create.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Aaguids.Create.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Aaguids.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Aaguids.Get.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Aaguids.Replace.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Aaguids.Replace.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Aaguids.Update.route", expected: 4) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Aaguids.Update.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Aaguids.Delete.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Aaguids.Delete.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Lifecycle.Activate.Run.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("OktaContracts1.Api.V1.Authenticators.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Activate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Activate.Run.route)
            }
            Self.record("OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Deactivate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Methods.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts1.Api.V1.Authenticators.Methods.List.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Methods.List.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Methods.Get.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Methods.Get.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Methods.Replace.route", expected: 3) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Methods.Replace.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Methods.VerifyRpIdDomain.route", expected: 4) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Methods.VerifyRpIdDomain.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.List.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.List.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Create.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Create.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Get.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Get.route) }
            Self.record("OktaContracts1.Api.V1.Authenticators.Replace.route", expected: 2) { Benchmark.consume(OktaContracts1.Api.V1.Authenticators.Replace.route) }
        }
    }
#endif
