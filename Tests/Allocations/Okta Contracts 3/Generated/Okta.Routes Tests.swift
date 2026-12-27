#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Okta_Contracts_3
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("OktaContracts3.Api.V1.Devices.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Devices.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts3.Api.V1.Devices.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Devices.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts3.Api.V1.Devices.Lifecycle.Suspend.Run.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Devices.Lifecycle.Suspend.Run.route) }
            Self.record("OktaContracts3.Api.V1.Devices.Lifecycle.Unsuspend.Run.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Devices.Lifecycle.Unsuspend.Run.route) }
            Self.record("OktaContracts3.Api.V1.Devices.OsAccounts.List.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Devices.OsAccounts.List.route) }
            Self.record("OktaContracts3.Api.V1.Devices.OsAccounts.Get.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Devices.OsAccounts.Get.route) }
            Self.record("OktaContracts3.Api.V1.Devices.Users.List.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Devices.Users.List.route) }
            Self.record("OktaContracts3.Api.V1.Devices.List.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Devices.List.route) }
            Self.record("OktaContracts3.Api.V1.Devices.Get.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Devices.Get.route) }
            Self.record("OktaContracts3.Api.V1.Devices.Delete.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Devices.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Directories.Groups.Modify.Run.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Directories.Groups.Modify.Run.route) }
            Self.record("OktaContracts3.Api.V1.Directories.Groups.Query.Create.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.Directories.Groups.Query.Create.route) }
            Self.record("OktaContracts3.Api.V1.Directories.Groups.Query.Get.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.Directories.Groups.Query.Get.route) }
            Self.record("OktaContracts3.Api.V1.Domains.Certificate.Replace.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Domains.Certificate.Replace.route) }
            Self.record("OktaContracts3.Api.V1.Domains.Get.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Domains.Get.route) }
            Self.record("OktaContracts3.Api.V1.Domains.Create.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Domains.Create.route) }
            Self.record("OktaContracts3.Api.V1.Domains.GetDomainId.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Domains.GetDomainId.route) }
            Self.record("OktaContracts3.Api.V1.Domains.Replace.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Domains.Replace.route) }
            Self.record("OktaContracts3.Api.V1.Domains.Delete.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Domains.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Domains.Verify.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Domains.Verify.route) }
            Self.record("OktaContracts3.Api.V1.Dr.Failback.Run.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Dr.Failback.Run.route) }
            Self.record("OktaContracts3.Api.V1.Dr.Failover.Run.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Dr.Failover.Run.route) }
            Self.record("OktaContracts3.Api.V1.Dr.Status.Get.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Dr.Status.Get.route) }
            Self.record("OktaContracts3.Api.V1.Dr.Status.GetDomain.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Dr.Status.GetDomain.route) }
            Self.record("OktaContracts3.Api.V1.EmailDomains.List.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EmailDomains.List.route) }
            Self.record("OktaContracts3.Api.V1.EmailDomains.Create.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EmailDomains.Create.route) }
            Self.record("OktaContracts3.Api.V1.EmailDomains.Get.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EmailDomains.Get.route) }
            Self.record("OktaContracts3.Api.V1.EmailDomains.Replace.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EmailDomains.Replace.route) }
            Self.record("OktaContracts3.Api.V1.EmailDomains.Delete.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.EmailDomains.Delete.route) }
            Self.record("OktaContracts3.Api.V1.EmailDomains.Verify.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.EmailDomains.Verify.route) }
            Self.record("OktaContracts3.Api.V1.EmailServers.Get.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EmailServers.Get.route) }
            Self.record("OktaContracts3.Api.V1.EmailServers.Create.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EmailServers.Create.route) }
            Self.record("OktaContracts3.Api.V1.EmailServers.GetEmailServerId.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EmailServers.GetEmailServerId.route) }
            Self.record("OktaContracts3.Api.V1.EmailServers.Update.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EmailServers.Update.route) }
            Self.record("OktaContracts3.Api.V1.EmailServers.Delete.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EmailServers.Delete.route) }
            Self.record("OktaContracts3.Api.V1.EmailServers.Test.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.EmailServers.Test.route) }
            Self.record("OktaContracts3.Api.V1.EventHooks.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.EventHooks.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts3.Api.V1.EventHooks.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.EventHooks.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts3.Api.V1.EventHooks.Lifecycle.Verify.Run.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.EventHooks.Lifecycle.Verify.Run.route) }
            Self.record("OktaContracts3.Api.V1.EventHooks.List.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EventHooks.List.route) }
            Self.record("OktaContracts3.Api.V1.EventHooks.Create.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EventHooks.Create.route) }
            Self.record("OktaContracts3.Api.V1.EventHooks.Get.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EventHooks.Get.route) }
            Self.record("OktaContracts3.Api.V1.EventHooks.Replace.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EventHooks.Replace.route) }
            Self.record("OktaContracts3.Api.V1.EventHooks.Delete.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.EventHooks.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Features.Dependencies.List.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Features.Dependencies.List.route) }
            Self.record("OktaContracts3.Api.V1.Features.Dependents.List.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Features.Dependents.List.route) }
            Self.record("OktaContracts3.Api.V1.Features.List.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Features.List.route) }
            Self.record("OktaContracts3.Api.V1.Features.Get.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Features.Get.route) }
            Self.record("OktaContracts3.Api.V1.Features.Update.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Features.Update.route) }
            Self.record("OktaContracts3.Api.V1.FirstPartyAppSettings.Get.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.FirstPartyAppSettings.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("OktaContracts3.Api.V1.FirstPartyAppSettings.Replace.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.FirstPartyAppSettings.Replace.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Rules.Lifecycle.Activate.Run.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Rules.Lifecycle.Activate.Run.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Rules.Lifecycle.Deactivate.Run.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Rules.Lifecycle.Deactivate.Run.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Rules.List.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Rules.List.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Rules.Create.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Rules.Create.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Rules.Get.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Rules.Get.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Rules.Replace.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Rules.Replace.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Rules.Delete.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Rules.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Apps.List.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Apps.List.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Owners.List.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Owners.List.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Owners.Create.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Owners.Create.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Owners.Delete.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Owners.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.List.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.List.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.ReplaceGroupIdRoleAssignmentIdAppName.route", expected: 4) {
                Benchmark.consume(OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.ReplaceGroupIdRoleAssignmentIdAppName.route)
            }
            Self.record("OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.DeleteGroupIdRoleAssignmentIdAppName.route", expected: 4) {
                Benchmark.consume(OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.DeleteGroupIdRoleAssignmentIdAppName.route)
            }
            Self.record("OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.ReplaceGroupIdRoleAssignmentIdAppNameAppId.route", expected: 4) {
                Benchmark.consume(OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.ReplaceGroupIdRoleAssignmentIdAppNameAppId.route)
            }
            Self.record("OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.DeleteGroupIdRoleAssignmentIdAppNameAppId.route", expected: 4) {
                Benchmark.consume(OktaContracts3.Api.V1.Groups.Roles.Targets.Catalog.Apps.DeleteGroupIdRoleAssignmentIdAppNameAppId.route)
            }
            Self.record("OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.List.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.List.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.Replace.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.Replace.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.Delete.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Roles.Targets.Groups.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Roles.List.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Roles.List.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Roles.Create.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Roles.Create.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Roles.Get.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Roles.Get.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Roles.Delete.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Roles.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Users.List.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Users.List.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Users.Replace.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Users.Replace.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Users.Delete.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Users.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Groups.List.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Groups.List.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Create.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Create.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Get.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Get.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Replace.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Replace.route) }
            Self.record("OktaContracts3.Api.V1.Groups.Delete.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Groups.Delete.route) }
            Self.record("OktaContracts3.Api.V1.HookKeys.Public.Get.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.HookKeys.Public.Get.route) }
            Self.record("OktaContracts3.Api.V1.HookKeys.List.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.HookKeys.List.route) }
            Self.record("OktaContracts3.Api.V1.HookKeys.Create.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.HookKeys.Create.route) }
            Self.record("OktaContracts3.Api.V1.HookKeys.Get.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.HookKeys.Get.route) }
            Self.record("OktaContracts3.Api.V1.HookKeys.Replace.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.HookKeys.Replace.route) }
            Self.record("OktaContracts3.Api.V1.HookKeys.Delete.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.HookKeys.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Assignees.Users.Get.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Assignees.Users.Get.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Values.Get.route", expected: 4) {
                Benchmark.consume(OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Values.Get.route)
            }
            Self.record("OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Get.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Governance.Bundles.Entitlements.Get.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Governance.Bundles.GetQuery.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Governance.Bundles.GetQuery.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Governance.Bundles.Create.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Governance.Bundles.Create.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Governance.Bundles.GetBundleId.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Governance.Bundles.GetBundleId.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Governance.Bundles.Replace.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Governance.Bundles.Replace.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Governance.Bundles.Delete.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Governance.Bundles.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Governance.OptIn.Get.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Governance.OptIn.Get.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Governance.OptIn.Run.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Governance.OptIn.Run.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Governance.OptOut.Run.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Governance.OptOut.Run.route) }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.GetResourceSetIdOrLabelRoleIdOrLabelQuery.route", expected: 4) {
                Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.GetResourceSetIdOrLabelRoleIdOrLabelQuery.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Update.route", expected: 4) {
                Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Update.route)
            }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.GetResourceSetIdOrLabelRoleIdOrLabelMemberId.route", expected: 4) {
                Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.GetResourceSetIdOrLabelRoleIdOrLabelMemberId.route)
            }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Delete.route", expected: 4) {
                Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Members.Delete.route)
            }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.GetResourceSetIdOrLabelQuery.route", expected: 3) {
                Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.GetResourceSetIdOrLabelQuery.route)
            }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Create.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Create.route) }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.GetResourceSetIdOrLabelRoleIdOrLabel.route", expected: 3) {
                Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.GetResourceSetIdOrLabelRoleIdOrLabel.route)
            }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Delete.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Bindings.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Resources.GetResourceSetIdOrLabelQuery.route", expected: 3) {
                Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Resources.GetResourceSetIdOrLabelQuery.route)
            }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Create.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Create.route) }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Update.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Update.route) }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Resources.GetResourceSetIdOrLabelResourceId.route", expected: 3) {
                Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Resources.GetResourceSetIdOrLabelResourceId.route)
            }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Replace.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Replace.route) }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Delete.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Resources.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.GetQuery.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.GetQuery.route) }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Create.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Create.route) }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.GetResourceSetIdOrLabel.route", expected: 2) {
                Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.GetResourceSetIdOrLabel.route)
            }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Replace.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Replace.route) }
            Self.record("OktaContracts3.Api.V1.Iam.ResourceSets.Delete.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.ResourceSets.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Roles.Permissions.GetRoleIdOrLabel.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Roles.Permissions.GetRoleIdOrLabel.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Roles.Permissions.GetRoleIdOrLabelPermissionType.route", expected: 3) {
                Benchmark.consume(OktaContracts3.Api.V1.Iam.Roles.Permissions.GetRoleIdOrLabelPermissionType.route)
            }
            Self.record("OktaContracts3.Api.V1.Iam.Roles.Permissions.Update.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Roles.Permissions.Update.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Roles.Permissions.Replace.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Roles.Permissions.Replace.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Roles.Permissions.Delete.route", expected: 3) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Roles.Permissions.Delete.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Roles.GetQuery.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Roles.GetQuery.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Roles.Create.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Roles.Create.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Roles.GetRoleIdOrLabel.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Roles.GetRoleIdOrLabel.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Roles.Replace.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Roles.Replace.route) }
            Self.record("OktaContracts3.Api.V1.Iam.Roles.Delete.route", expected: 2) { Benchmark.consume(OktaContracts3.Api.V1.Iam.Roles.Delete.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Get.route", expected: 5) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Get.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Create.route", expected: 5) {
                Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Create.route)
            }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Delete.route", expected: 5) {
                Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Groups.Membership.Delete.route)
            }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Groups.Create.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Groups.Create.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Groups.Get.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Groups.Get.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Groups.Update.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Groups.Update.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Groups.Delete.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Groups.Delete.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Sessions.List.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Sessions.List.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Sessions.Create.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Sessions.Create.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Sessions.Get.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Sessions.Get.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Sessions.Delete.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Sessions.Delete.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Sessions.BulkDelete.route", expected: 5) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Sessions.BulkDelete.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Sessions.BulkGroupMembershipsDelete.route", expected: 5) {
                Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Sessions.BulkGroupMembershipsDelete.route)
            }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Sessions.BulkGroupMembershipsUpsert.route", expected: 5) {
                Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Sessions.BulkGroupMembershipsUpsert.route)
            }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Sessions.BulkGroupsDelete.route", expected: 5) {
                Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Sessions.BulkGroupsDelete.route)
            }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Sessions.BulkGroupsUpsert.route", expected: 5) {
                Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Sessions.BulkGroupsUpsert.route)
            }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Sessions.BulkUpsert.route", expected: 5) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Sessions.BulkUpsert.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Sessions.StartImport.route", expected: 5) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Sessions.StartImport.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Users.Create.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Users.Create.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Users.Get.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Users.Get.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Users.Replace.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Users.Replace.route) }
            Self.record("OktaContracts3.Api.V1.IdentitySources.Users.Update.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Users.Update.route) }
        }

        @Test
        func `Routes 4`() {
            Self.record("OktaContracts3.Api.V1.IdentitySources.Users.Delete.route", expected: 4) { Benchmark.consume(OktaContracts3.Api.V1.IdentitySources.Users.Delete.route) }
        }
    }
#endif
