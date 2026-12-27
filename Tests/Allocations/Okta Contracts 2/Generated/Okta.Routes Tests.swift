#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Okta_Contracts_2
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.List.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.List.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Create.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Create.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Delete.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.AssociatedServers.Delete.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Claims.List.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Claims.List.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Claims.Create.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Claims.Create.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Claims.Get.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Claims.Get.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Claims.Replace.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Claims.Replace.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Claims.Delete.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Claims.Delete.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.List.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.List.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.DeleteAuthServerIdClientId.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.DeleteAuthServerIdClientId.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.Get.route", expected: 5) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.Get.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.DeleteAuthServerIdClientIdTokenId.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Clients.Tokens.DeleteAuthServerIdClientIdTokenId.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Clients.List.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Clients.List.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Credentials.Keys.List.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Credentials.Keys.List.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Credentials.Keys.Get.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Credentials.Keys.Get.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle.KeyRotate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Credentials.Lifecycle.KeyRotate.Run.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Lifecycle.Activate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Lifecycle.Activate.Run.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Lifecycle.Deactivate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Lifecycle.Activate.Run.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Lifecycle.Activate.Run.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Lifecycle.Deactivate.Run.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Lifecycle.Activate.Run.route", expected: 6) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Lifecycle.Activate.Run.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Lifecycle.Deactivate.Run.route", expected: 6) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.List.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.List.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Create.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Create.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Get.route", expected: 5) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Get.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Replace.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Replace.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Delete.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Rules.Delete.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.List.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.List.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Create.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Create.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Get.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Get.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Replace.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Replace.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Policies.Delete.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Policies.Delete.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Lifecycle.Activate.Run.route", expected: 6) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Lifecycle.Activate.Run.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Lifecycle.Deactivate.Run.route", expected: 6) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.List.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.List.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Create.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Create.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Get.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Get.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Delete.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Resourceservercredentials.Keys.Delete.route)
            }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Scopes.List.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Scopes.List.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Scopes.Create.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Scopes.Create.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Scopes.Get.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Scopes.Get.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Scopes.Replace.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Scopes.Replace.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Scopes.Delete.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Scopes.Delete.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.List.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.List.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Create.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Create.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Get.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Replace.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Replace.route) }
            Self.record("OktaContracts2.Api.V1.AuthorizationServers.Delete.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.AuthorizationServers.Delete.route) }
            Self.record("OktaContracts2.Api.V1.Behaviors.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Behaviors.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts2.Api.V1.Behaviors.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Behaviors.Lifecycle.Deactivate.Run.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OktaContracts2.Api.V1.Behaviors.List.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Behaviors.List.route) }
            Self.record("OktaContracts2.Api.V1.Behaviors.Create.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Behaviors.Create.route) }
            Self.record("OktaContracts2.Api.V1.Behaviors.Get.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Behaviors.Get.route) }
            Self.record("OktaContracts2.Api.V1.Behaviors.Replace.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Behaviors.Replace.route) }
            Self.record("OktaContracts2.Api.V1.Behaviors.Delete.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Behaviors.Delete.route) }
            Self.record("OktaContracts2.Api.V1.BotProtection.Configuration.Get.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.BotProtection.Configuration.Get.route) }
            Self.record("OktaContracts2.Api.V1.BotProtection.Configuration.Create.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.BotProtection.Configuration.Create.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Domains.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Domains.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.Error.Customized.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.Error.Customized.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.Error.Customized.Replace.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.Error.Customized.Replace.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.Error.Customized.Delete.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.Error.Customized.Delete.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.Error.Default.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.Error.Default.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Replace.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Replace.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Delete.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.Error.Preview.Delete.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.Error.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.Error.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Replace.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Replace.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Delete.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.SignIn.Customized.Delete.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.SignIn.Default.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.SignIn.Default.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.SignIn.Preview.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.SignIn.Preview.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.SignIn.Preview.Replace.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.SignIn.Preview.Replace.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.SignIn.Preview.Delete.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.SignIn.Preview.Delete.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.SignIn.WidgetVersions.List.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.SignIn.WidgetVersions.List.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.SignIn.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.SignIn.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Replace.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Pages.SignOut.Customized.Replace.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Preview.Get.route", expected: 5) {
                Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Preview.Get.route)
            }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.List.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.List.route)
            }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Create.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Create.route)
            }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.DeleteBrandIdTemplateName.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.DeleteBrandIdTemplateName.route)
            }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Get.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Get.route)
            }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Replace.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.Replace.route)
            }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.DeleteBrandIdTemplateNameCustomizationId.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.Customizations.DeleteBrandIdTemplateNameCustomizationId.route)
            }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent.Preview.Get.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent.Preview.Get.route)
            }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent.Get.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.DefaultContent.Get.route)
            }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Get.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Replace.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.Settings.Replace.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.List.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.List.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Templates.Email.Test.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Templates.Email.Test.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Themes.BackgroundImage.Create.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Themes.BackgroundImage.Create.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Themes.BackgroundImage.Delete.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Themes.BackgroundImage.Delete.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Themes.Favicon.Create.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Themes.Favicon.Create.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Themes.Favicon.Delete.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Themes.Favicon.Delete.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Themes.Logo.Create.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Themes.Logo.Create.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Themes.Logo.Delete.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Themes.Logo.Delete.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Themes.List.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Themes.List.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Themes.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Themes.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Themes.Replace.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Themes.Replace.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("OktaContracts2.Api.V1.Brands.WellKnownUris.Customized.Get.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.Brands.WellKnownUris.Customized.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.WellKnownUris.Customized.Replace.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.Brands.WellKnownUris.Customized.Replace.route) }
            Self.record("OktaContracts2.Api.V1.Brands.WellKnownUris.GetBrandIdQuery.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.WellKnownUris.GetBrandIdQuery.route) }
            Self.record("OktaContracts2.Api.V1.Brands.WellKnownUris.GetBrandIdPath.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.Brands.WellKnownUris.GetBrandIdPath.route) }
            Self.record("OktaContracts2.Api.V1.Brands.List.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Brands.List.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Create.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Create.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Get.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Get.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Replace.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Replace.route) }
            Self.record("OktaContracts2.Api.V1.Brands.Delete.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Brands.Delete.route) }
            Self.record("OktaContracts2.Api.V1.Captchas.List.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Captchas.List.route) }
            Self.record("OktaContracts2.Api.V1.Captchas.Create.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Captchas.Create.route) }
            Self.record("OktaContracts2.Api.V1.Captchas.Get.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Captchas.Get.route) }
            Self.record("OktaContracts2.Api.V1.Captchas.Update.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Captchas.Update.route) }
            Self.record("OktaContracts2.Api.V1.Captchas.Replace.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Captchas.Replace.route) }
            Self.record("OktaContracts2.Api.V1.Captchas.Delete.route", expected: 2) { Benchmark.consume(OktaContracts2.Api.V1.Captchas.Delete.route) }
            Self.record("OktaContracts2.Api.V1.DeviceAssurances.List.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.DeviceAssurances.List.route) }
            Self.record("OktaContracts2.Api.V1.DeviceAssurances.Create.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.DeviceAssurances.Create.route) }
            Self.record("OktaContracts2.Api.V1.DeviceAssurances.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.DeviceAssurances.Get.route) }
            Self.record("OktaContracts2.Api.V1.DeviceAssurances.Replace.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.DeviceAssurances.Replace.route) }
            Self.record("OktaContracts2.Api.V1.DeviceAssurances.Delete.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.DeviceAssurances.Delete.route) }
            Self.record("OktaContracts2.Api.V1.DeviceIntegrations.Lifecycle.Activate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.DeviceIntegrations.Lifecycle.Activate.Run.route)
            }
            Self.record("OktaContracts2.Api.V1.DeviceIntegrations.Lifecycle.Deactivate.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts2.Api.V1.DeviceIntegrations.Lifecycle.Deactivate.Run.route)
            }
            Self.record("OktaContracts2.Api.V1.DeviceIntegrations.List.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.DeviceIntegrations.List.route) }
            Self.record("OktaContracts2.Api.V1.DeviceIntegrations.Get.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.DeviceIntegrations.Get.route) }
            Self.record("OktaContracts2.Api.V1.DevicePostureChecks.Default.List.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.DevicePostureChecks.Default.List.route) }
            Self.record("OktaContracts2.Api.V1.DevicePostureChecks.List.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.DevicePostureChecks.List.route) }
            Self.record("OktaContracts2.Api.V1.DevicePostureChecks.Create.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.DevicePostureChecks.Create.route) }
            Self.record("OktaContracts2.Api.V1.DevicePostureChecks.Get.route", expected: 4) { Benchmark.consume(OktaContracts2.Api.V1.DevicePostureChecks.Get.route) }
            Self.record("OktaContracts2.Api.V1.DevicePostureChecks.Replace.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.DevicePostureChecks.Replace.route) }
            Self.record("OktaContracts2.Api.V1.DevicePostureChecks.Delete.route", expected: 3) { Benchmark.consume(OktaContracts2.Api.V1.DevicePostureChecks.Delete.route) }
        }
    }
#endif
