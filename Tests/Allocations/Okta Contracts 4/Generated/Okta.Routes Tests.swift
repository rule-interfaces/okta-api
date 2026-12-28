#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Okta_Contracts_4
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Keys.Active.List.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Keys.Active.List.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Keys.Generate.Run.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Keys.Generate.Run.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Keys.ListQuery.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Keys.ListQuery.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Keys.Create.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Keys.Create.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Keys.GetKid.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Keys.GetKid.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Keys.Replace.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Keys.Replace.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Keys.Delete.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Keys.Delete.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Keys.ListIdpId.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Keys.ListIdpId.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Keys.GetIdpId.route", expected: 4) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Keys.GetIdpId.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Keys.Clone.route", expected: 4) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Keys.Clone.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle.Publish.Run.route", expected: 4) {
                Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle.Publish.Run.route)
            }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle.Publish.X509CaCert.route", expected: 4) {
                Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle.Publish.X509CaCert.route)
            }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle.Publish.PemFile.route", expected: 4) {
                Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Csrs.Lifecycle.Publish.PemFile.route)
            }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Csrs.List.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Csrs.List.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Csrs.Create.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Csrs.Create.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Csrs.Get.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Csrs.Get.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Credentials.Csrs.Delete.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Credentials.Csrs.Delete.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Users.Credentials.Tokens.List.route", expected: 4) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Users.Credentials.Tokens.List.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Users.List.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Users.List.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Users.Get.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Users.Get.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Users.Update.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Users.Update.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Users.Delete.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Users.Delete.route) }
            Self.record("OktaContracts4.Api.V1.Idps.List.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Idps.List.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Create.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Create.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Get.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Replace.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Replace.route) }
            Self.record("OktaContracts4.Api.V1.Idps.Delete.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Idps.Delete.route) }
            Self.record("OktaContracts4.Api.V1.InlineHooks.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.InlineHooks.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts4.Api.V1.InlineHooks.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.InlineHooks.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts4.Api.V1.InlineHooks.List.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.InlineHooks.List.route) }
            Self.record("OktaContracts4.Api.V1.InlineHooks.Create.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.InlineHooks.Create.route) }
            Self.record("OktaContracts4.Api.V1.InlineHooks.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.InlineHooks.Get.route) }
            Self.record("OktaContracts4.Api.V1.InlineHooks.Update.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.InlineHooks.Update.route) }
            Self.record("OktaContracts4.Api.V1.InlineHooks.Replace.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.InlineHooks.Replace.route) }
            Self.record("OktaContracts4.Api.V1.InlineHooks.Delete.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.InlineHooks.Delete.route) }
            Self.record("OktaContracts4.Api.V1.InlineHooks.Execute.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.InlineHooks.Execute.route) }
            Self.record("OktaContracts4.Api.V1.LogStreams.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.LogStreams.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts4.Api.V1.LogStreams.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.LogStreams.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts4.Api.V1.LogStreams.List.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.LogStreams.List.route) }
            Self.record("OktaContracts4.Api.V1.LogStreams.Create.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.LogStreams.Create.route) }
            Self.record("OktaContracts4.Api.V1.LogStreams.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.LogStreams.Get.route) }
            Self.record("OktaContracts4.Api.V1.LogStreams.Replace.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.LogStreams.Replace.route) }
            Self.record("OktaContracts4.Api.V1.LogStreams.Delete.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.LogStreams.Delete.route) }
            Self.record("OktaContracts4.Api.V1.Logs.List.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Logs.List.route) }
            Self.record("OktaContracts4.Api.V1.Mappings.List.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Mappings.List.route) }
            Self.record("OktaContracts4.Api.V1.Mappings.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Mappings.Get.route) }
            Self.record("OktaContracts4.Api.V1.Mappings.Update.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Mappings.Update.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Schemas.Apps.Default.Get.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Schemas.Apps.Default.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OktaContracts4.Api.V1.Meta.Schemas.Apps.Default.Create.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Schemas.Apps.Default.Create.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Schemas.Group.Default.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Schemas.Group.Default.Get.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Schemas.Group.Default.Create.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Schemas.Group.Default.Create.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Schemas.LogStream.List.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Schemas.LogStream.List.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Schemas.LogStream.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Schemas.LogStream.Get.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.List.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.List.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Create.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Create.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Get.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Delete.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Schemas.User.LinkedObjects.Delete.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Schemas.User.Get.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Schemas.User.Get.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Schemas.User.Update.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Schemas.User.Update.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Types.User.List.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Types.User.List.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Types.User.Create.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Types.User.Create.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Types.User.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Types.User.Get.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Types.User.Update.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Types.User.Update.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Types.User.Replace.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Types.User.Replace.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Types.User.Delete.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Types.User.Delete.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Uischemas.List.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Uischemas.List.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Uischemas.Create.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Uischemas.Create.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Uischemas.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Uischemas.Get.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Uischemas.Replace.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Uischemas.Replace.route) }
            Self.record("OktaContracts4.Api.V1.Meta.Uischemas.Delete.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Meta.Uischemas.Delete.route) }
            Self.record("OktaContracts4.Api.V1.Org.Captcha.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Captcha.Get.route) }
            Self.record("OktaContracts4.Api.V1.Org.Captcha.Replace.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Captcha.Replace.route) }
            Self.record("OktaContracts4.Api.V1.Org.Captcha.Delete.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Captcha.Delete.route) }
            Self.record("OktaContracts4.Api.V1.Org.Contacts.List.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Contacts.List.route) }
            Self.record("OktaContracts4.Api.V1.Org.Contacts.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Contacts.Get.route) }
            Self.record("OktaContracts4.Api.V1.Org.Contacts.Replace.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Contacts.Replace.route) }
            Self.record("OktaContracts4.Api.V1.Org.Email.Bounces.RemoveList.Run.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Email.Bounces.RemoveList.Run.route) }
            Self.record("OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.List.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.List.route) }
            Self.record("OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Create.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Create.route) }
            Self.record("OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Factors.YubikeyToken.Tokens.Get.route) }
            Self.record("OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting.Get.route", expected: 3) {
                Benchmark.consume(OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting.Get.route)
            }
            Self.record("OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting.Create.route", expected: 3) {
                Benchmark.consume(OktaContracts4.Api.V1.Org.OrgSettings.ThirdPartyAdminSetting.Create.route)
            }
            Self.record("OktaContracts4.Api.V1.Org.Preferences.HideEndUserFooter.Run.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Org.Preferences.HideEndUserFooter.Run.route) }
            Self.record("OktaContracts4.Api.V1.Org.Preferences.ShowEndUserFooter.Run.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Org.Preferences.ShowEndUserFooter.Run.route) }
            Self.record("OktaContracts4.Api.V1.Org.Preferences.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Preferences.Get.route) }
            Self.record("OktaContracts4.Api.V1.Org.Privacy.Aerial.Grant.Run.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Privacy.Aerial.Grant.Run.route) }
            Self.record("OktaContracts4.Api.V1.Org.Privacy.Aerial.Revoke.Run.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Privacy.Aerial.Revoke.Run.route) }
            Self.record("OktaContracts4.Api.V1.Org.Privacy.Aerial.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Privacy.Aerial.Get.route) }
            Self.record("OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.OptIn.Run.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.OptIn.Run.route) }
            Self.record("OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.OptOut.Run.route", expected: 3) {
                Benchmark.consume(OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.OptOut.Run.route)
            }
            Self.record("OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.Get.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Org.Privacy.OktaCommunication.Get.route) }
            Self.record("OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Get.route) }
            Self.record("OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Update.route", expected: 2) {
                Benchmark.consume(OktaContracts4.Api.V1.Org.Privacy.OktaSupport.CasesValue.Update.route)
            }
            Self.record("OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Extend.Run.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Extend.Run.route) }
            Self.record("OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Grant.Run.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Grant.Run.route) }
            Self.record("OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Revoke.Run.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Revoke.Run.route) }
            Self.record("OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Privacy.OktaSupport.Get.route) }
            Self.record("OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting.Get.route", expected: 3) {
                Benchmark.consume(OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting.Get.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting.Create.route", expected: 3) {
                Benchmark.consume(OktaContracts4.Api.V1.Org.Settings.AutoAssignAdminAppSetting.Create.route)
            }
            Self.record("OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting.Get.route", expected: 3) {
                Benchmark.consume(OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting.Get.route)
            }
            Self.record("OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting.Replace.route", expected: 3) {
                Benchmark.consume(OktaContracts4.Api.V1.Org.Settings.ClientPrivilegesSetting.Replace.route)
            }
            Self.record("OktaContracts4.Api.V1.Org.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Get.route) }
            Self.record("OktaContracts4.Api.V1.Org.Create.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Create.route) }
            Self.record("OktaContracts4.Api.V1.Org.Replace.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Org.Replace.route) }
            Self.record("OktaContracts4.Api.V1.Orgs.Create.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Orgs.Create.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Simulate.Run.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Simulate.Run.route) }
            Self.record("OktaContracts4.Api.V1.Policies.App.List.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.App.List.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Mappings.List.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Mappings.List.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Mappings.Create.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Mappings.Create.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Mappings.Get.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Mappings.Get.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Mappings.Delete.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Mappings.Delete.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Rules.Lifecycle.Activate.Run.route", expected: 4) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Rules.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Rules.Lifecycle.Deactivate.Run.route", expected: 4) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Rules.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Rules.List.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Rules.List.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Rules.Create.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Rules.Create.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Rules.Get.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Rules.Get.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Rules.Replace.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Rules.Replace.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Rules.Delete.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Rules.Delete.route) }
            Self.record("OktaContracts4.Api.V1.Policies.List.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Policies.List.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Create.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Create.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Get.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Get.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Replace.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Replace.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Delete.route", expected: 2) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Delete.route) }
            Self.record("OktaContracts4.Api.V1.Policies.Clone.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.Policies.Clone.route) }
            Self.record("OktaContracts4.Api.V1.PrincipalRateLimits.List.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.PrincipalRateLimits.List.route) }
            Self.record("OktaContracts4.Api.V1.PrincipalRateLimits.Create.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.PrincipalRateLimits.Create.route) }
            Self.record("OktaContracts4.Api.V1.PrincipalRateLimits.Get.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.PrincipalRateLimits.Get.route) }
            Self.record("OktaContracts4.Api.V1.PrincipalRateLimits.Replace.route", expected: 3) { Benchmark.consume(OktaContracts4.Api.V1.PrincipalRateLimits.Replace.route) }
        }
    }
#endif
